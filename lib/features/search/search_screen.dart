import 'package:flutter/material.dart';
import 'package:Jobs_app/core/helper/lists.dart';
import 'package:Jobs_app/core/theme/styles.dart';
import 'package:Jobs_app/features/home/widgets/costum_search.dart';
import 'package:Jobs_app/features/search/models/job_model.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Job> filteredJobs = [];

  @override
  void initState() {
    super.initState();
    filteredJobs = Applist.jobs;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ✅ دالة البحث
  void searchJobs(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredJobs = Applist.jobs;
      } else {
        filteredJobs = Applist.jobs.where((job) {
          final titleMatch = job.title.toLowerCase().contains(
            query.toLowerCase(),
          );
          final companyMatch = job.subtitle.toLowerCase().contains(
            query.toLowerCase(),
          );
          final locationMatch = job.location.toLowerCase().contains(
            query.toLowerCase(),
          );

          return titleMatch || companyMatch || locationMatch;
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
          iconSize: 30,
        ),
        centerTitle: true,
        title: Text("Search", style: Styles.poppinsSemiBold16),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ✅ استخدم التصميم الأصلي مع منطق البحث
            CostumSearch(
              showFocusBorder: true,

              controller: searchController, // ✅ ربط الـ controller
              onChanged: searchJobs, // ✅ ربط دالة البحث
            ),

            const SizedBox(height: 24),

            // ✅ نتائج البحث
            Expanded(
              child: filteredJobs.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "No jobs found",
                            style: Styles.poppinsmedium14.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: filteredJobs.length,
                      itemBuilder: (context, index) {
                        final job = filteredJobs[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: Image.asset(job.leading, width: 45),
                            title: Text(
                              job.title,
                              style: Styles.poppinsSemiBold16,
                            ),
                            subtitle: Text(
                              job.subtitle,
                              style: Styles.PoppinsRegular15.copyWith(
                                fontSize: 13,
                              ),
                            ),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(job.salary, style: Styles.poppinsmedium14),
                                const SizedBox(height: 4),
                                Text(
                                  job.location,
                                  style: Styles.poppinsmedium14.copyWith(
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              // الإجراء عند الضغط
                            },
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 16),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
