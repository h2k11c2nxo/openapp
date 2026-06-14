import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mp_driverplus_app/config/navigation/app_navigation.dart';
import 'package:mp_driverplus_app/config/styles/app_text_styles.dart';
import 'package:mp_driverplus_app/injection_container.dart';
import '../../../core/services/graphql_service/debug/graphql_debug_provider.dart';

void showPopUpDebug(BuildContext context) async {
  final debugProvider = getIt<GraphQLDebugProvider>();
  debugProvider.showOverlay();
  await showDialog(
    context: appNavigation.navigatorKey.currentContext ?? context,
    builder: (context) => SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      width: MediaQuery.of(context).size.width * 0.9,
      child: Material(
        color: Colors.transparent,
        child: ValueListenableBuilder<int>(
          valueListenable: debugProvider.entriesNotifier,
          builder: (context, _, __) {
            return Align(
              alignment: Alignment.bottomRight,
              child: Container(
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green),
                ),
                child: DefaultTabController(
                  length: 3,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(height: 30, width: 30),
                          Text(
                            "DEBUG: ${debugProvider.entries.length.toString()}",
                            style: AppTextStyle.textBodyB4.copyWith(color: Colors.green),
                          ),
                          GestureDetector(
                            onTap: context.pop,
                            child: SizedBox(height: 30, width: 30, child: Icon(Icons.close)),
                          ),
                        ],
                      ),

                      TabBar(
                        labelColor: Colors.blue,
                        indicatorColor: Colors.blueAccent,
                        tabs: const [
                          Tab(text: "Request"),
                          Tab(text: "Response"),
                          Tab(text: "Error"),
                        ],
                      ),
                      Expanded(
                        child: TabBarView(
                          children: [
                            // REQUEST TAB
                            _buildListView(debugProvider, (GraphQLDebugEntry entry) => _prettyPrint(entry.query)),

                            // RESPONSE TAB
                            _buildListView(debugProvider, (GraphQLDebugEntry entry) => _prettyPrint(entry.variables)),

                            // ERROR TAB
                            _buildListView(
                              debugProvider,
                              (GraphQLDebugEntry entry) => entry.error != null ? entry.error.toString() : 'No Error',
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          onPressed: () => debugProvider.clear(),
                          icon: const Icon(Icons.restore_from_trash, color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
  debugProvider.hideOverlay();
}

Widget _buildListView(GraphQLDebugProvider provider, String Function(GraphQLDebugEntry) contentBuilder) {
  return ListView.builder(
    itemCount: provider.entries.length,
    padding: EdgeInsets.symmetric(horizontal: 10),
    itemBuilder: (context, index) {
      final entry = provider.entries[index];
      return ExpansionTile(
        title: Text(
          '${index + 1} - [${entry.time.hour}:${entry.time.minute}:${entry.time.second}] - ${entry.operation}',
          style: AppTextStyle.textBodyB6.copyWith(color: Colors.black),
        ),
        children: [
          Container(
            width: double.infinity,
            color: Colors.grey.shade200,
            padding: EdgeInsets.all(8),
            child: SelectableText(
              contentBuilder(entry),
              style: AppTextStyle.textBodyB8.copyWith(color: Colors.black),
            ),
          ),
        ],
      );
    },
  );
}

String _prettyPrint(dynamic json) {
  if (json == null) return 'null';
  const encoder = JsonEncoder.withIndent('  ');
  try {
    return encoder.convert(json);
  } catch (e) {
    return json.toString();
  }
}
