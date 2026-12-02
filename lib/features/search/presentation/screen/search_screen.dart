import 'package:bookease/core/DI/dependancy_injection.dart';
import 'package:bookease/core/routes/routes.dart';
import 'package:bookease/features/search/presentation/cubit/search_cubit.dart';
import 'package:bookease/features/search/presentation/widgets/search_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final SearchCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = getIt<SearchCubit>();
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            SearchFormFieldWidget(
              controller: cubit.searchController,
              label: "Search...",
              suffixIcon: const Icon(Icons.search),
              cubit: cubit,
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                bloc: cubit,
                builder: (context, state) {
                  if (state is SearchEmpty) {
                    return const Center(
                      child: Text("No results found"),
                    );
                  }
                  if (state is SearchError) {
                    return Center(
                      child: Text(state.message),
                    );
                  }
                  if (state is SearchSuccess) {
                    return ListView.builder(
                      itemCount: cubit.searchModel?.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              Routes.bookings,
                              arguments: cubit.searchModel?.data?[index],
                            );
                          },
                          child: ListTile(
                            title: Text(
                              cubit.searchModel?.data?[index].name ?? "No name",
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return Center(
                    child: Text("Search for a service"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}











// import 'package:bookease/core/DI/dependancy_injection.dart';
// import 'package:bookease/core/widgets/custon_form_field.dart';
// import 'package:bookease/features/search/presentation/cubit/search_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class SearchScreen extends StatelessWidget {
//   final SearchCubit cubit = getIt<SearchCubit>();
//   SearchScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 20.w),
//         child: Column(
//           children: [
//             CustomTextFormField(
//               controller: cubit.searchController,
//               label: "Search...",
//               suffixIcon: Icon(Icons.search),
//               textController: cubit.searchController.text,
//             ),
//             BlocBuilder<SearchCubit, SearchState>(
//               bloc: cubit,
//               builder: (context, state) {
//                 if(state is SearchEmpty){
//                   return Center(child: Text("No results found"));
//                 } else if(state is SearchError){
//                   return Center(child: Text(state.message));
//                 }
//                 return Expanded(
//                   child: cubit.searchController.text.isNotEmpty || cubit.searchModel != null ? ListView.builder(
//                     itemCount: cubit.searchModel?.data?.length ?? 0,
//                     itemBuilder: (context, index) {
//                       return ListTile(title: Text(cubit.searchModel?.data?[index].name ?? "No name"));
//                     },
//                   ) : SizedBox()
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
