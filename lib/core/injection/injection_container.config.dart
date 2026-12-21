// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/ads/data/repositories/admob_ads_repository.dart'
    as _i483;
import '../../features/ads/domain/repositories/ads_repository.dart' as _i1055;
import '../../features/ads/domain/usecase/ads_usecases.dart' as _i594;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecase/account_usecases.dart' as _i509;
import '../../features/auth/presentation/cubit/auth_cubit.dart' as _i117;
import '../../features/auth/presentation/cubit/sign_in_cubit.dart' as _i329;
import '../../features/catalog/data/datasources/mock_dashboard_datasource.dart'
    as _i641;
import '../../features/catalog/data/datasources/saved_tracks_local_datasource.dart'
    as _i913;
import '../../features/catalog/data/datasources/user_roadmaps_local_datasource.dart'
    as _i1071;
import '../../features/catalog/data/repositories/catalog_repository_impl.dart'
    as _i428;
import '../../features/catalog/data/repositories/saved_tracks_repository_impl.dart'
    as _i534;
import '../../features/catalog/data/repositories/user_roadmaps_repository_impl.dart'
    as _i633;
import '../../features/catalog/domain/repositories/catalog_repository.dart'
    as _i1018;
import '../../features/catalog/domain/repositories/saved_tracks_repository.dart'
    as _i452;
import '../../features/catalog/domain/repositories/user_roadmaps_repository.dart'
    as _i409;
import '../../features/catalog/domain/usecase/get_explore_data.dart' as _i4;
import '../../features/catalog/domain/usecase/get_role_technologies.dart'
    as _i59;
import '../../features/catalog/domain/usecase/get_track_detail.dart' as _i875;
import '../../features/catalog/domain/usecase/saved_tracks.dart' as _i385;
import '../../features/catalog/domain/usecase/user_roadmaps.dart' as _i301;
import '../../features/catalog/presentation/cubit/explore_cubit.dart' as _i979;
import '../../features/catalog/presentation/cubit/position_detail_cubit.dart'
    as _i1012;
import '../../features/catalog/presentation/cubit/roadmap_picker_cubit.dart'
    as _i966;
import '../../features/catalog/presentation/cubit/roadmaps_cubit.dart' as _i152;
import '../../features/catalog/presentation/cubit/track_detail_cubit.dart'
    as _i805;
import '../../features/content/data/datasources/content_asset_datasource.dart'
    as _i915;
import '../../features/content/data/repositories/content_repository_impl.dart'
    as _i463;
import '../../features/content/domain/repositories/content_repository.dart'
    as _i1027;
import '../../features/content/domain/usecase/load_catalog.dart' as _i750;
import '../../features/practice/data/datasources/practice_local_datasource.dart'
    as _i264;
import '../../features/practice/data/datasources/saved_questions_local_datasource.dart'
    as _i423;
import '../../features/practice/data/repositories/practice_repository_impl.dart'
    as _i862;
import '../../features/practice/data/repositories/saved_questions_repository_impl.dart'
    as _i559;
import '../../features/practice/domain/repositories/practice_gate.dart'
    as _i841;
import '../../features/practice/domain/repositories/practice_repository.dart'
    as _i980;
import '../../features/practice/domain/repositories/saved_questions_repository.dart'
    as _i677;
import '../../features/practice/domain/usecase/find_completed_result.dart'
    as _i414;
import '../../features/practice/domain/usecase/get_interview_history.dart'
    as _i207;
import '../../features/practice/domain/usecase/get_practice_hub.dart' as _i1036;
import '../../features/practice/domain/usecase/get_review_queue.dart' as _i188;
import '../../features/practice/domain/usecase/pick_mock_interview.dart'
    as _i123;
import '../../features/practice/domain/usecase/practice_usecases.dart' as _i673;
import '../../features/practice/domain/usecase/saved_question_usecases.dart'
    as _i796;
import '../../features/practice/presentation/cubit/interview_history_cubit.dart'
    as _i873;
import '../../features/practice/presentation/cubit/practice_cubit.dart'
    as _i411;
import '../../features/practice/presentation/cubit/practice_hub_cubit.dart'
    as _i269;
import '../../features/practice/presentation/cubit/result_cubit.dart' as _i36;
import '../../features/practice/presentation/cubit/saved_questions_cubit.dart'
    as _i836;
import '../../features/premium/data/datasources/usage_local_datasource.dart'
    as _i49;
import '../../features/premium/data/repositories/revenuecat_purchase_repository.dart'
    as _i563;
import '../../features/premium/data/repositories/usage_repository_impl.dart'
    as _i109;
import '../../features/premium/domain/repositories/purchase_repository.dart'
    as _i158;
import '../../features/premium/domain/repositories/usage_repository.dart'
    as _i599;
import '../../features/premium/domain/usecase/practice_access.dart' as _i486;
import '../../features/premium/domain/usecase/premium_usecases.dart' as _i785;
import '../../features/premium/presentation/cubit/paywall_cubit.dart' as _i231;
import '../../features/premium/presentation/cubit/quota_cubit.dart' as _i272;
import '../../features/profile/data/datasources/avatar_local_datasource.dart'
    as _i544;
import '../../features/profile/data/datasources/profile_local_datasource.dart'
    as _i1046;
import '../../features/profile/data/repositories/profile_repository_impl.dart'
    as _i334;
import '../../features/profile/domain/repositories/profile_repository.dart'
    as _i894;
import '../../features/profile/domain/usecase/profile_usecases.dart' as _i852;
import '../../features/profile/presentation/cubit/edit_profile_cubit.dart'
    as _i990;
import '../../features/profile/presentation/cubit/onboarding_cubit.dart'
    as _i934;
import '../../features/profile/presentation/cubit/profile_cubit.dart' as _i37;
import '../../features/reminder/data/datasources/reminder_local_datasource.dart'
    as _i874;
import '../../features/reminder/data/repositories/reminder_repository_impl.dart'
    as _i819;
import '../../features/reminder/data/services/local_notification_scheduler.dart'
    as _i958;
import '../../features/reminder/domain/repositories/notification_scheduler.dart'
    as _i902;
import '../../features/reminder/domain/repositories/reminder_repository.dart'
    as _i731;
import '../../features/reminder/domain/usecase/plan_reminders.dart' as _i842;
import '../../features/reminder/domain/usecase/reminder_usecases.dart' as _i620;
import '../../features/reminder/presentation/cubit/reminder_cubit.dart'
    as _i319;
import '../../features/sync/data/repositories/firestore_sync_repository.dart'
    as _i978;
import '../../features/sync/domain/repositories/cloud_sync_repository.dart'
    as _i576;
import '../../features/sync/domain/usecase/learner_sync.dart' as _i1037;
import '../../features/theme/presentation/cubit/theme_cubit.dart' as _i5;
import '../analytics/app_analytics.dart' as _i1033;
import '../helpers/app_clock.dart' as _i472;
import '../utils/datasources/base_repository.dart' as _i961;
import '../utils/dio_api/dio_configuration.dart' as _i721;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final practiceGateModule = _$PracticeGateModule();
  gh.factory<_i5.ThemeCubit>(() => _i5.ThemeCubit());
  gh.lazySingleton<_i472.AppClock>(() => _i472.AppClock());
  gh.lazySingleton<_i721.DioConfiguration>(() => _i721.DioConfiguration());
  gh.lazySingleton<_i641.MockDashboardDataSource>(
      () => _i641.MockDashboardDataSource());
  gh.lazySingleton<_i915.ContentAssetDataSource>(
      () => _i915.ContentAssetDataSource());
  gh.lazySingleton<_i1046.ProfileLocalDataSource>(
      () => _i1046.HiveProfileLocalDataSource());
  gh.lazySingleton<_i158.PurchaseRepository>(
      () => _i563.RevenueCatPurchaseRepository());
  gh.lazySingleton<_i902.NotificationScheduler>(
      () => _i958.LocalNotificationScheduler());
  gh.lazySingleton<_i1071.UserRoadmapsLocalDataSource>(
      () => _i1071.HiveUserRoadmapsLocalDataSource());
  gh.lazySingleton<_i787.AuthRepository>(() => _i153.AuthRepositoryImpl());
  gh.lazySingleton<_i423.SavedQuestionsLocalDataSource>(
      () => _i423.HiveSavedQuestionsLocalDataSource());
  gh.lazySingleton<_i1055.AdsRepository>(() => _i483.AdMobAdsRepository());
  gh.lazySingleton<_i544.AvatarLocalDataSource>(
      () => _i544.FileAvatarLocalDataSource());
  gh.lazySingleton<_i576.CloudSyncRepository>(
      () => _i978.FirestoreSyncRepository());
  gh.lazySingleton<_i264.PracticeLocalDataSource>(
      () => _i264.HivePracticeLocalDataSource());
  gh.lazySingleton<_i874.ReminderLocalDataSource>(
      () => _i874.HiveReminderLocalDataSource());
  gh.factory<_i509.WatchAuthUser>(
      () => _i509.WatchAuthUser(gh<_i787.AuthRepository>()));
  gh.factory<_i509.SignInWithGoogle>(
      () => _i509.SignInWithGoogle(gh<_i787.AuthRepository>()));
  gh.factory<_i509.SignInWithFacebook>(
      () => _i509.SignInWithFacebook(gh<_i787.AuthRepository>()));
  gh.factory<_i509.RequestPhoneCode>(
      () => _i509.RequestPhoneCode(gh<_i787.AuthRepository>()));
  gh.factory<_i509.ConfirmPhoneCode>(
      () => _i509.ConfirmPhoneCode(gh<_i787.AuthRepository>()));
  gh.lazySingleton<_i49.UsageLocalDataSource>(
      () => _i49.HiveUsageLocalDataSource());
  gh.lazySingleton<_i677.SavedQuestionsRepository>(() =>
      _i559.SavedQuestionsRepositoryImpl(
          gh<_i423.SavedQuestionsLocalDataSource>()));
  gh.factory<_i620.RequestNotificationPermission>(() =>
      _i620.RequestNotificationPermission(gh<_i902.NotificationScheduler>()));
  gh.lazySingleton<_i785.PurchaseIdentity>(() => _i785.PurchaseIdentity(
        gh<_i787.AuthRepository>(),
        gh<_i158.PurchaseRepository>(),
      ));
  gh.lazySingleton<_i913.SavedTracksLocalDataSource>(
      () => _i913.HiveSavedTracksLocalDataSource());
  gh.lazySingleton<_i1033.AppAnalytics>(() => _i1033.FirebaseAppAnalytics());
  gh.lazySingleton<_i1027.ContentRepository>(
      () => _i463.ContentRepositoryImpl(gh<_i915.ContentAssetDataSource>()));
  gh.factory<_i796.GetSavedQuestions>(() => _i796.GetSavedQuestions(
        gh<_i1027.ContentRepository>(),
        gh<_i677.SavedQuestionsRepository>(),
      ));
  gh.factory<_i796.ToggleSavedQuestion>(
      () => _i796.ToggleSavedQuestion(gh<_i677.SavedQuestionsRepository>()));
  gh.factory<_i796.WatchSavedQuestions>(
      () => _i796.WatchSavedQuestions(gh<_i677.SavedQuestionsRepository>()));
  gh.factory<_i750.LoadCatalog>(
      () => _i750.LoadCatalog(gh<_i1027.ContentRepository>()));
  gh.lazySingleton<_i961.BaseRepository>(
      () => _i961.BaseRepository(gh<_i721.DioConfiguration>()));
  gh.lazySingleton<_i409.UserRoadmapsRepository>(
      () => _i633.UserRoadmapsRepositoryImpl(
            gh<_i1071.UserRoadmapsLocalDataSource>(),
            gh<_i472.AppClock>(),
          ));
  gh.factory<_i785.LoadStorePackages>(
      () => _i785.LoadStorePackages(gh<_i158.PurchaseRepository>()));
  gh.factory<_i785.PurchasePackage>(
      () => _i785.PurchasePackage(gh<_i158.PurchaseRepository>()));
  gh.factory<_i785.RestorePurchases>(
      () => _i785.RestorePurchases(gh<_i158.PurchaseRepository>()));
  gh.lazySingleton<_i599.UsageRepository>(
      () => _i109.UsageRepositoryImpl(gh<_i49.UsageLocalDataSource>()));
  gh.factory<_i836.SavedQuestionsCubit>(() => _i836.SavedQuestionsCubit(
        gh<_i796.GetSavedQuestions>(),
        gh<_i796.ToggleSavedQuestion>(),
        gh<_i796.WatchSavedQuestions>(),
      ));
  gh.lazySingleton<_i731.ReminderRepository>(
      () => _i819.ReminderRepositoryImpl(gh<_i874.ReminderLocalDataSource>()));
  gh.lazySingleton<_i894.ProfileRepository>(() => _i334.ProfileRepositoryImpl(
        gh<_i1046.ProfileLocalDataSource>(),
        gh<_i544.AvatarLocalDataSource>(),
        gh<_i472.AppClock>(),
      ));
  gh.factory<_i620.GetReminderSettings>(
      () => _i620.GetReminderSettings(gh<_i731.ReminderRepository>()));
  gh.lazySingleton<_i486.PracticeAccess>(() => _i486.PracticeAccess(
        gh<_i158.PurchaseRepository>(),
        gh<_i599.UsageRepository>(),
        gh<_i1027.ContentRepository>(),
        gh<_i472.AppClock>(),
      ));
  gh.factory<_i231.PaywallCubit>(() => _i231.PaywallCubit(
        gh<_i158.PurchaseRepository>(),
        gh<_i785.LoadStorePackages>(),
        gh<_i785.PurchasePackage>(),
        gh<_i785.RestorePurchases>(),
      ));
  gh.lazySingleton<_i980.PracticeRepository>(() => _i862.PracticeRepositoryImpl(
        gh<_i1027.ContentRepository>(),
        gh<_i264.PracticeLocalDataSource>(),
        gh<_i472.AppClock>(),
      ));
  gh.lazySingleton<_i452.SavedTracksRepository>(() =>
      _i534.SavedTracksRepositoryImpl(gh<_i913.SavedTracksLocalDataSource>()));
  gh.factory<_i301.GetUserRoadmaps>(
      () => _i301.GetUserRoadmaps(gh<_i409.UserRoadmapsRepository>()));
  gh.factory<_i301.AddUserRoadmap>(
      () => _i301.AddUserRoadmap(gh<_i409.UserRoadmapsRepository>()));
  gh.factory<_i301.SelectUserRoadmap>(
      () => _i301.SelectUserRoadmap(gh<_i409.UserRoadmapsRepository>()));
  gh.factory<_i301.RemoveUserRoadmap>(
      () => _i301.RemoveUserRoadmap(gh<_i409.UserRoadmapsRepository>()));
  gh.factory<_i301.SetRoadmapAddons>(
      () => _i301.SetRoadmapAddons(gh<_i409.UserRoadmapsRepository>()));
  gh.factory<_i301.AddCustomRoadmap>(
      () => _i301.AddCustomRoadmap(gh<_i409.UserRoadmapsRepository>()));
  gh.lazySingleton<_i841.PracticeGate>(
      () => practiceGateModule.gate(gh<_i486.PracticeAccess>()));
  gh.factory<_i1036.GetPracticeHub>(() => _i1036.GetPracticeHub(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
        gh<_i894.ProfileRepository>(),
      ));
  gh.factory<_i272.QuotaCubit>(
      () => _i272.QuotaCubit(gh<_i486.PracticeAccess>()));
  gh.factory<_i852.GetProfile>(
      () => _i852.GetProfile(gh<_i894.ProfileRepository>()));
  gh.factory<_i852.SaveProfile>(
      () => _i852.SaveProfile(gh<_i894.ProfileRepository>()));
  gh.factory<_i852.StoreAvatar>(
      () => _i852.StoreAvatar(gh<_i894.ProfileRepository>()));
  gh.factory<_i852.GetAvatarPath>(
      () => _i852.GetAvatarPath(gh<_i894.ProfileRepository>()));
  gh.factory<_i852.FillProfileFromAccount>(
      () => _i852.FillProfileFromAccount(gh<_i894.ProfileRepository>()));
  gh.factory<_i594.ShouldShowAds>(() => _i594.ShouldShowAds(
        gh<_i1055.AdsRepository>(),
        gh<_i486.PracticeAccess>(),
      ));
  gh.factory<_i673.ResumePractice>(
      () => _i673.ResumePractice(gh<_i980.PracticeRepository>()));
  gh.factory<_i673.ClearPracticeHistory>(
      () => _i673.ClearPracticeHistory(gh<_i980.PracticeRepository>()));
  gh.factory<_i673.SavePractice>(
      () => _i673.SavePractice(gh<_i980.PracticeRepository>()));
  gh.factory<_i673.SubmitPractice>(
      () => _i673.SubmitPractice(gh<_i980.PracticeRepository>()));
  gh.factory<_i673.GetPracticeResult>(
      () => _i673.GetPracticeResult(gh<_i980.PracticeRepository>()));
  gh.factory<_i620.SaveReminderSettings>(() => _i620.SaveReminderSettings(
        gh<_i731.ReminderRepository>(),
        gh<_i902.NotificationScheduler>(),
      ));
  gh.factory<_i673.StartPractice>(() => _i673.StartPractice(
        gh<_i980.PracticeRepository>(),
        gh<_i841.PracticeGate>(),
      ));
  gh.factory<_i414.FindCompletedResult>(() => _i414.FindCompletedResult(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
      ));
  gh.factory<_i207.GetInterviewHistory>(() => _i207.GetInterviewHistory(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
      ));
  gh.factory<_i123.PickMockInterview>(() => _i123.PickMockInterview(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
      ));
  gh.factory<_i301.SuggestRoadmapLevel>(
      () => _i301.SuggestRoadmapLevel(gh<_i894.ProfileRepository>()));
  gh.lazySingleton<_i1037.LearnerSync>(() => _i1037.LearnerSync(
        gh<_i787.AuthRepository>(),
        gh<_i576.CloudSyncRepository>(),
        gh<_i980.PracticeRepository>(),
        gh<_i894.ProfileRepository>(),
        gh<_i452.SavedTracksRepository>(),
        gh<_i409.UserRoadmapsRepository>(),
        gh<_i599.UsageRepository>(),
        gh<_i677.SavedQuestionsRepository>(),
        fillProfile: gh<_i852.FillProfileFromAccount>(),
      ));
  gh.lazySingleton<_i1018.CatalogRepository>(() => _i428.CatalogRepositoryImpl(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
        gh<_i894.ProfileRepository>(),
        gh<_i452.SavedTracksRepository>(),
        gh<_i409.UserRoadmapsRepository>(),
        gh<_i641.MockDashboardDataSource>(),
        gh<_i472.AppClock>(),
      ));
  gh.factory<_i509.ClearLocalLearnerData>(() => _i509.ClearLocalLearnerData(
        gh<_i980.PracticeRepository>(),
        gh<_i894.ProfileRepository>(),
        gh<_i452.SavedTracksRepository>(),
        gh<_i409.UserRoadmapsRepository>(),
        gh<_i599.UsageRepository>(),
        gh<_i677.SavedQuestionsRepository>(),
      ));
  gh.factory<_i509.ResetProgressEverywhere>(() => _i509.ResetProgressEverywhere(
        gh<_i980.PracticeRepository>(),
        gh<_i1037.LearnerSync>(),
      ));
  gh.factory<_i873.InterviewHistoryCubit>(
      () => _i873.InterviewHistoryCubit(gh<_i207.GetInterviewHistory>()));
  gh.factory<_i411.PracticeCubit>(() => _i411.PracticeCubit(
        gh<_i673.StartPractice>(),
        gh<_i673.ResumePractice>(),
        gh<_i673.SavePractice>(),
        gh<_i673.SubmitPractice>(),
        analytics: gh<_i1033.AppAnalytics>(),
        toggleSaved: gh<_i796.ToggleSavedQuestion>(),
      ));
  gh.factory<_i509.DeleteAccount>(() => _i509.DeleteAccount(
        gh<_i787.AuthRepository>(),
        gh<_i1037.LearnerSync>(),
        gh<_i509.ClearLocalLearnerData>(),
        gh<_i1033.AppAnalytics>(),
      ));
  gh.factory<_i385.GetSavedTrackIds>(
      () => _i385.GetSavedTrackIds(gh<_i452.SavedTracksRepository>()));
  gh.factory<_i385.ToggleSavedTrack>(
      () => _i385.ToggleSavedTrack(gh<_i452.SavedTracksRepository>()));
  gh.factory<_i301.OpenTrackRoadmap>(() => _i301.OpenTrackRoadmap(
        gh<_i409.UserRoadmapsRepository>(),
        gh<_i301.SuggestRoadmapLevel>(),
      ));
  gh.factory<_i319.ReminderCubit>(() => _i319.ReminderCubit(
        gh<_i620.GetReminderSettings>(),
        gh<_i620.SaveReminderSettings>(),
      ));
  gh.factory<_i509.SignOut>(() => _i509.SignOut(
        gh<_i787.AuthRepository>(),
        gh<_i1037.LearnerSync>(),
        gh<_i509.ClearLocalLearnerData>(),
      ));
  gh.lazySingleton<_i594.ShowInterstitialAfterSession>(
      () => _i594.ShowInterstitialAfterSession(
            gh<_i1055.AdsRepository>(),
            gh<_i594.ShouldShowAds>(),
          ));
  gh.factory<_i188.GetReviewQueue>(() => _i188.GetReviewQueue(
        gh<_i1027.ContentRepository>(),
        gh<_i980.PracticeRepository>(),
        gh<_i472.AppClock>(),
      ));
  gh.factory<_i329.SignInCubit>(() => _i329.SignInCubit(
        gh<_i509.SignInWithGoogle>(),
        gh<_i509.SignInWithFacebook>(),
        gh<_i509.RequestPhoneCode>(),
        gh<_i509.ConfirmPhoneCode>(),
        gh<_i1037.LearnerSync>(),
        purchases: gh<_i158.PurchaseRepository>(),
      ));
  gh.factory<_i36.ResultCubit>(
      () => _i36.ResultCubit(gh<_i673.GetPracticeResult>()));
  gh.factory<_i301.AddPositionRoadmap>(() => _i301.AddPositionRoadmap(
        gh<_i409.UserRoadmapsRepository>(),
        gh<_i1018.CatalogRepository>(),
      ));
  gh.factory<_i4.GetTracks>(
      () => _i4.GetTracks(gh<_i1018.CatalogRepository>()));
  gh.factory<_i4.GetExploreDashboard>(
      () => _i4.GetExploreDashboard(gh<_i1018.CatalogRepository>()));
  gh.factory<_i4.WatchProgress>(
      () => _i4.WatchProgress(gh<_i1018.CatalogRepository>()));
  gh.factory<_i59.GetRoleTechnologies>(
      () => _i59.GetRoleTechnologies(gh<_i1018.CatalogRepository>()));
  gh.factory<_i875.GetTrackDetail>(
      () => _i875.GetTrackDetail(gh<_i1018.CatalogRepository>()));
  gh.factory<_i301.GetPositions>(
      () => _i301.GetPositions(gh<_i1018.CatalogRepository>()));
  gh.factory<_i301.GetPositionDetail>(
      () => _i301.GetPositionDetail(gh<_i1018.CatalogRepository>()));
  gh.factory<_i1012.PositionDetailCubit>(() => _i1012.PositionDetailCubit(
        gh<_i301.GetPositionDetail>(),
        gh<_i301.SetRoadmapAddons>(),
        gh<_i4.WatchProgress>(),
      ));
  gh.factory<_i990.EditProfileCubit>(() => _i990.EditProfileCubit(
        gh<_i852.GetProfile>(),
        gh<_i852.GetAvatarPath>(),
        gh<_i852.StoreAvatar>(),
        gh<_i852.SaveProfile>(),
        gh<_i4.GetTracks>(),
        gh<_i620.RequestNotificationPermission>(),
        analytics: gh<_i1033.AppAnalytics>(),
        authUser: gh<_i509.WatchAuthUser>(),
      ));
  gh.factory<_i842.PlanReminders>(() => _i842.PlanReminders(
        gh<_i472.AppClock>(),
        gh<_i894.ProfileRepository>(),
        gh<_i980.PracticeRepository>(),
        gh<_i188.GetReviewQueue>(),
      ));
  gh.factory<_i152.RoadmapsCubit>(() => _i152.RoadmapsCubit(
        gh<_i301.GetUserRoadmaps>(),
        gh<_i301.SelectUserRoadmap>(),
        gh<_i301.RemoveUserRoadmap>(),
        gh<_i4.GetTracks>(),
        gh<_i4.GetExploreDashboard>(),
        gh<_i301.GetPositions>(),
        gh<_i4.WatchProgress>(),
      ));
  gh.factory<_i117.AuthCubit>(() => _i117.AuthCubit(
        gh<_i509.WatchAuthUser>(),
        gh<_i509.SignOut>(),
        gh<_i509.DeleteAccount>(),
      ));
  gh.factory<_i269.PracticeHubCubit>(() => _i269.PracticeHubCubit(
        gh<_i1036.GetPracticeHub>(),
        gh<_i4.GetExploreDashboard>(),
        gh<_i188.GetReviewQueue>(),
        gh<_i796.GetSavedQuestions>(),
        gh<_i4.WatchProgress>(),
        gh<_i796.WatchSavedQuestions>(),
      ));
  gh.factory<_i966.RoadmapPickerCubit>(() => _i966.RoadmapPickerCubit(
        gh<_i4.GetTracks>(),
        gh<_i385.GetSavedTrackIds>(),
        gh<_i301.GetUserRoadmaps>(),
        gh<_i301.SuggestRoadmapLevel>(),
        gh<_i852.GetProfile>(),
        gh<_i301.GetPositions>(),
        gh<_i301.AddPositionRoadmap>(),
        gh<_i301.AddCustomRoadmap>(),
      ));
  gh.factory<_i805.TrackDetailCubit>(() => _i805.TrackDetailCubit(
        gh<_i875.GetTrackDetail>(),
        gh<_i385.ToggleSavedTrack>(),
        gh<_i4.WatchProgress>(),
        analytics: gh<_i1033.AppAnalytics>(),
      ));
  gh.factory<_i37.ProfileCubit>(() => _i37.ProfileCubit(
        gh<_i852.GetProfile>(),
        gh<_i852.GetAvatarPath>(),
        gh<_i4.GetExploreDashboard>(),
        gh<_i4.GetTracks>(),
        gh<_i509.ResetProgressEverywhere>(),
        gh<_i4.WatchProgress>(),
        analytics: gh<_i1033.AppAnalytics>(),
      ));
  gh.factory<_i979.ExploreCubit>(() => _i979.ExploreCubit(
        gh<_i4.GetTracks>(),
        gh<_i4.GetExploreDashboard>(),
        gh<_i852.GetProfile>(),
        gh<_i301.OpenTrackRoadmap>(),
        gh<_i59.GetRoleTechnologies>(),
        gh<_i301.GetUserRoadmaps>(),
        gh<_i875.GetTrackDetail>(),
        gh<_i4.WatchProgress>(),
      ));
  gh.factory<_i934.OnboardingCubit>(() => _i934.OnboardingCubit(
        gh<_i4.GetTracks>(),
        gh<_i852.SaveProfile>(),
        analytics: gh<_i1033.AppAnalytics>(),
        getRoleTechnologies: gh<_i59.GetRoleTechnologies>(),
      ));
  gh.lazySingleton<_i620.ReminderSync>(() => _i620.ReminderSync(
        gh<_i731.ReminderRepository>(),
        gh<_i902.NotificationScheduler>(),
        gh<_i842.PlanReminders>(),
        gh<_i980.PracticeRepository>(),
        gh<_i894.ProfileRepository>(),
      ));
  return getIt;
}

class _$PracticeGateModule extends _i486.PracticeGateModule {}
