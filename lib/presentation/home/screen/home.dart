import 'package:findoc/bloc/bloc/image_data_bloc.dart';
import 'package:findoc/presentation/home/widget/image_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  static const routeName = "/home";
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    context.read<ImageDataBloc>().add(FetchImageEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home", style: Theme.of(context).textTheme.titleLarge),
      ),
      body: BlocBuilder<ImageDataBloc, ImageDataState>(
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is ImageDataLoadingState) {
            return Center(
              child: CircularProgressIndicator(color: Colors.orange),
            );
          }
          if (state is ImageDataErrorState) {
            return Center(
              child: Text(
                state.errorMessage,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: Colors.red),
              ),
            );
          }
          if (state is ImageResDataState) {
            return ImageBuilder(imageData: state.data);
          }
          return const SizedBox();
        },
      ),
    );
  }
}
