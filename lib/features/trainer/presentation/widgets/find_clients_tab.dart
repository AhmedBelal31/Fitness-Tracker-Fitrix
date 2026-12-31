import 'package:fitrix/core/common_ui/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/user_dto.dart';
import '../cubits/trainer_requests_cubit.dart';
import 'find_clients/clients_empty_state.dart';
import 'find_clients/clients_search_bar.dart';
import 'find_clients/clients_search_list.dart';
import 'find_clients/send_client_request_dialog.dart';

class FindClientsTab extends StatefulWidget {
  const FindClientsTab({super.key});

  @override
  State<FindClientsTab> createState() => _FindClientsTabState();
}

class _FindClientsTabState extends State<FindClientsTab> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<UserDto> _allUsers = [];
  List<UserDto> _filteredUsers = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String _searchTerm = '';

  @override
  void initState() {
    super.initState();
    _fetchUsers(reset: true);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchUsers({required bool reset}) async {
    if (_isLoading || (!reset && !_hasMore)) return;
    setState(() {
      _isLoading = true;
      _currentPage = reset ? 1 : _currentPage + 1;
    });
    context.read<TrainerRequestsCubit>().getAllUsers(
      searchTerm: _searchTerm.isEmpty ? null : _searchTerm,
      pageNumber: _currentPage,
    );
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent * 0.9 &&
        _searchTerm.isEmpty) {
      _fetchUsers(reset: false);
    }
  }

  List<UserDto> _filterUsers(List<UserDto> users, String term) {
    if (term.isEmpty) return List.from(users);
    final query = term.toLowerCase();
    return users
        .where(
          (user) =>
              '${user.firstName} ${user.lastName}'.toLowerCase().contains(
                query,
              ) ||
              user.email.toLowerCase().contains(query),
        )
        .toList();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchTerm = value;
      _filteredUsers = _filterUsers(_allUsers, value);
    });
    _fetchUsers(reset: true);
  }

  void _handleState(BuildContext context, TrainerRequestsState state) {
    if (state is AllUsersLoaded) {
      setState(() {
        if (_currentPage == 1) {
          _allUsers = state.users;
        } else {
          _allUsers.addAll(state.users);
        }
        _filteredUsers = _filterUsers(_allUsers, _searchTerm);
        _hasMore = state.users.length >= 10;
        _isLoading = false;
      });
    } else if (state is TrainerRequestsError) {
      setState(() => _isLoading = false);
    }
  }

  void _showSendRequestDialog(UserDto user) {
    final cubit = context.read<TrainerRequestsCubit>();
    final s = S.of(context);

    showDialog(
      context: context,
      builder: (_) => SendClientRequestDialog(
        user: user,
        onSend: (message) {
          cubit.sendRequest(userId: user.userId, message: message);
          if (mounted) {
            showSuccessSnackBar(context: context, message: s.request_sent);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TrainerRequestsCubit, TrainerRequestsState>(
      listener: _handleState,
      child: Column(
        children: [
          ClientsSearchBar(
            controller: _searchController,
            onChanged: _onSearchChanged,
            onClear: () {
              _searchController.clear();
              _onSearchChanged('');
            },
          ),
          Expanded(
            child: _filteredUsers.isEmpty && !_isLoading
                ? ClientsEmptyState(hasSearchTerm: _searchTerm.isNotEmpty)
                : ClientsSearchList(
                    scrollController: _scrollController,
                    users: _filteredUsers,
                    isLoading: _isLoading,
                    onRefresh: () => _fetchUsers(reset: true),
                    onSendRequest: _showSendRequestDialog,
                  ),
          ),
        ],
      ),
    );
  }
}
