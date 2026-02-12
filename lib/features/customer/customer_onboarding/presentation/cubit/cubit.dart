import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muebly/features/customer/customer_onboarding/domain/repositories/customer_onboarding_repository.dart';
import 'package:muebly/features/customer/customer_onboarding/presentation/cubit/state.dart';

class CustomerOnboardingCubit extends Cubit<CustomerOnboardingState> {
  CustomerOnboardingCubit({
    required this.repository,
  }) : super(const CustomerOnboardingState());

  final CustomerOnboardingRepository repository;
}
