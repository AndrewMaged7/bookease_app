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

import '../../features/auth/data/repo/auth_repo_impl.dart' as _i984;
import '../../features/auth/data/sources/auth_data_source.dart' as _i282;
import '../../features/auth/data/sources/auth_data_source_impl.dart' as _i779;
import '../../features/auth/domain/repo/auth_repo.dart' as _i170;
import '../../features/auth/domain/useCases/forgot_pass_use_case.dart' as _i135;
import '../../features/auth/domain/useCases/login_use_case.dart' as _i617;
import '../../features/auth/domain/useCases/register_use_case.dart' as _i1006;
import '../../features/auth/domain/useCases/reset_pass_use_case.dart' as _i123;
import '../../features/auth/presentation/cubit/auth_cubit.dart' as _i117;
import '../../features/bookings/data/repo/bookings_repo_impl.dart' as _i826;
import '../../features/bookings/data/sources/bookings_data_source.dart'
    as _i264;
import '../../features/bookings/data/sources/bookings_data_source_impl.dart'
    as _i465;
import '../../features/bookings/domain/repo/bookings_repo.dart' as _i25;
import '../../features/bookings/domain/useCases/confirm_booking_use_case.dart'
    as _i972;
import '../../features/bookings/domain/useCases/get_availabilities_use_case.dart'
    as _i1006;
import '../../features/bookings/domain/useCases/get_my_bookings_use_case.dart'
    as _i584;
import '../../features/bookings/domain/useCases/get_specialists_use_case.dart'
    as _i853;
import '../../features/bookings/presentation/cubit/bookongs_cubit.dart'
    as _i372;
import '../../features/home/data/repo/home_repo_impl.dart' as _i1024;
import '../../features/home/data/source/home_data_source.dart' as _i6;
import '../../features/home/data/source/home_data_source_impl.dart' as _i2;
import '../../features/home/domain/repo/home_repo.dart' as _i280;
import '../../features/home/domain/useCases/add_to_favorites_use_case.dart'
    as _i987;
import '../../features/home/domain/useCases/delete_favorite_use_case.dart'
    as _i177;
import '../../features/home/domain/useCases/get_categories_use_case.dart'
    as _i1002;
import '../../features/home/domain/useCases/get_favorites_use_case.dart'
    as _i208;
import '../../features/home/domain/useCases/get_services_use_case.dart'
    as _i156;
import '../../features/home/domain/useCases/get_user_data_use_case.dart'
    as _i793;
import '../../features/home/presentation/cubit/home_cubit.dart' as _i9;
import '../../features/main/presentation/cubit/main_cubit.dart' as _i552;
import '../../features/profile/data/repo/profile_repo_impl.dart' as _i256;
import '../../features/profile/data/sources/profile_data_source.dart' as _i785;
import '../../features/profile/data/sources/profile_data_source_impl.dart'
    as _i199;
import '../../features/profile/domain/repo/profile_repo.dart' as _i364;
import '../../features/profile/domain/useCases/edit_profile_use_case.dart'
    as _i203;
import '../../features/profile/domain/useCases/get_profile_use_case.dart'
    as _i343;
import '../../features/profile/presentation/cubit/profile_cubit.dart' as _i36;
import '../../features/search/data/repo/search_repo_impl.dart' as _i396;
import '../../features/search/data/sources/search_data_source.dart' as _i481;
import '../../features/search/data/sources/search_data_source_impl.dart'
    as _i317;
import '../../features/search/domain/repo/search_repo.dart' as _i1033;
import '../../features/search/domain/useCases/search_use_case.dart' as _i868;
import '../../features/search/presentation/cubit/search_cubit.dart' as _i341;
import '../api/api_manager.dart' as _i1047;
import '../api/end_points.dart' as _i950;
import '../cache/cache.dart' as _i228;
import '../services/app_services.dart' as _i462;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i950.EndPoints>(() => _i950.EndPoints());
    gh.factory<_i552.MainCubit>(() => _i552.MainCubit());
    gh.singleton<_i228.HiveCacheHelper>(() => _i228.HiveCacheHelper());
    gh.singleton<_i462.AppServices>(() => _i462.AppServices());
    gh.singleton<_i1047.ApiManager>(
      () => _i1047.ApiManager(gh<_i950.EndPoints>()),
    );
    gh.factory<_i785.ProfileDataSource>(
      () => _i199.ProfileDataSourceImpl(gh<_i1047.ApiManager>()),
    );
    gh.factory<_i264.BookingsDataSource>(
      () => _i465.BookingsDataSourceImpl(gh<_i1047.ApiManager>()),
    );
    gh.factory<_i6.HomeDataSource>(
      () => _i2.HomeDataSourceImpl(gh<_i1047.ApiManager>()),
    );
    gh.factory<_i481.SearchDataSource>(
      () => _i317.SearchDataSourceImpl(gh<_i1047.ApiManager>()),
    );
    gh.factory<_i282.AuthDataSource>(
      () => _i779.AuthDataSourceImpl(gh<_i1047.ApiManager>()),
    );
    gh.factory<_i170.AuthRepo>(
      () => _i984.AuthRepoImpl(gh<_i282.AuthDataSource>()),
    );
    gh.factory<_i25.BookingsRepo>(
      () => _i826.BookingsRepoImpl(gh<_i264.BookingsDataSource>()),
    );
    gh.factory<_i1006.GetAvailabilitiesUseCase>(
      () =>
          _i1006.GetAvailabilitiesUseCase(detailsRepo: gh<_i25.BookingsRepo>()),
    );
    gh.factory<_i584.GetMyBookingsUseCase>(
      () => _i584.GetMyBookingsUseCase(gh<_i25.BookingsRepo>()),
    );
    gh.factory<_i853.GetSpecialistsUseCase>(
      () => _i853.GetSpecialistsUseCase(gh<_i25.BookingsRepo>()),
    );
    gh.factory<_i1033.SearchRepo>(
      () => _i396.SearchRepoImpl(gh<_i481.SearchDataSource>()),
    );
    gh.factory<_i868.SearchUseCase>(
      () => _i868.SearchUseCase(gh<_i1033.SearchRepo>()),
    );
    gh.factory<_i364.ProfileRepo>(
      () => _i256.ProfileRepoImpl(gh<_i785.ProfileDataSource>()),
    );
    gh.factory<_i617.LoginUseCase>(
      () => _i617.LoginUseCase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i1006.RegisterUseCase>(
      () => _i1006.RegisterUseCase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i123.ResetPasswordUseCase>(
      () => _i123.ResetPasswordUseCase(gh<_i170.AuthRepo>()),
    );
    gh.factory<_i341.SearchCubit>(
      () => _i341.SearchCubit(gh<_i868.SearchUseCase>()),
    );
    gh.factory<_i280.HomeRepo>(
      () => _i1024.HomeRepoImpl(gh<_i6.HomeDataSource>()),
    );
    gh.factory<_i135.ForgotPassUseCase>(
      () => _i135.ForgotPassUseCase(authRepo: gh<_i170.AuthRepo>()),
    );
    gh.factory<_i1002.GetCategoriesUseCase>(
      () => _i1002.GetCategoriesUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i208.GetFavoritesUseCase>(
      () => _i208.GetFavoritesUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i156.GetServicesUseCase>(
      () => _i156.GetServicesUseCase(gh<_i280.HomeRepo>()),
    );
    gh.singleton<_i117.AuthCubit>(
      () => _i117.AuthCubit(
        gh<_i1006.RegisterUseCase>(),
        gh<_i617.LoginUseCase>(),
        gh<_i135.ForgotPassUseCase>(),
        gh<_i123.ResetPasswordUseCase>(),
      ),
    );
    gh.factory<_i343.GetProfileUseCase>(
      () => _i343.GetProfileUseCase(gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i972.ConfirmBookingUseCase>(
      () => _i972.ConfirmBookingUseCase(gh<_i25.BookingsRepo>()),
    );
    gh.factory<_i203.EditProfileUseCase>(
      () => _i203.EditProfileUseCase(profileRepo: gh<_i364.ProfileRepo>()),
    );
    gh.factory<_i987.AddToFavoritesUseCase>(
      () => _i987.AddToFavoritesUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i177.DeleteFavoriteUseCase>(
      () => _i177.DeleteFavoriteUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i793.GetUserDataUseCase>(
      () => _i793.GetUserDataUseCase(gh<_i280.HomeRepo>()),
    );
    gh.factory<_i372.BookingsCubit>(
      () => _i372.BookingsCubit(
        gh<_i853.GetSpecialistsUseCase>(),
        gh<_i1006.GetAvailabilitiesUseCase>(),
        gh<_i972.ConfirmBookingUseCase>(),
        gh<_i584.GetMyBookingsUseCase>(),
      ),
    );
    gh.singleton<_i36.ProfileCubit>(
      () => _i36.ProfileCubit(
        gh<_i343.GetProfileUseCase>(),
        gh<_i203.EditProfileUseCase>(),
      ),
    );
    gh.singleton<_i9.HomeCubit>(
      () => _i9.HomeCubit(
        gh<_i1002.GetCategoriesUseCase>(),
        gh<_i156.GetServicesUseCase>(),
        gh<_i987.AddToFavoritesUseCase>(),
        gh<_i208.GetFavoritesUseCase>(),
        gh<_i177.DeleteFavoriteUseCase>(),
        gh<_i793.GetUserDataUseCase>(),
      ),
    );
    return this;
  }
}
