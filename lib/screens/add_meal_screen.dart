import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_fundamentals/cubits/meals_cubit/meals_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_fundamentals/widgets/image_input.dart';
import 'package:go_router/go_router.dart';

class AddMealScreen extends StatefulWidget {
  const AddMealScreen({super.key});

  @override
  State<AddMealScreen> createState() => _AddMealScreenState();
}

class _AddMealScreenState extends State<AddMealScreen> {
final _formKey = GlobalKey<FormState>();
  

  String _enteredTitle = '';
  String _enteredSummary = '';
  String _enteredInstructions = '';
  String _enteredCreatorName ='';
  File? _pickedImage;
  
  bool _isVegan = false;
  bool _isVegetarian = false;
  bool _isGlutenFree = false;
  bool _isLactoseFree = false;

 void _submitData() {
    final isValid = _formKey.currentState!.validate();
    
    if (!isValid || _pickedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide all fields and an image.')),
      );
      return;
    }

    _formKey.currentState!.save();

    context.read<MealsCubit>().addMeal(
      title: _enteredTitle,
      summary: _enteredSummary,
      instructions: _enteredInstructions,
      creatorName: _enteredCreatorName,
      imageFile: _pickedImage!,
      isVegan: _isVegan,
      isVegetarian: _isVegetarian,
      isGlutenFree: _isGlutenFree,
      isLactoseFree: _isLactoseFree,
    );
    
   context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Meal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ImageInput(onPickImage: (image) => _pickedImage = image),
              const SizedBox(height: 20),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Enter title' : null,
                onSaved: (value)=>_enteredTitle =value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Summary',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Enter summary' : null,
                onSaved: (value) => _enteredSummary = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Creator name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Enter email' : null,
                onSaved: (value) => _enteredCreatorName = value!,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Instructions',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) => value!.isEmpty ? 'Enter instructions' : null,
                onSaved: (value) => _enteredInstructions = value!,
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: const Text('Vegan'),
                value: _isVegan,
                onChanged: (val) => setState(() => _isVegan = val!),
              ),
              CheckboxListTile(
                title: const Text('Vegetarian'),
                value: _isVegetarian,
                onChanged: (val) => setState(() => _isVegetarian = val!),
              ),
              CheckboxListTile(
                title: const Text('Gluten-Free'),
                value: _isGlutenFree,
                onChanged: (val) => setState(() => _isGlutenFree = val!),
              ),
              CheckboxListTile(
                title: const Text('Lactose-Free'),
                value: _isLactoseFree,
                onChanged: (val) => setState(() => _isLactoseFree = val!),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitData,
                  child: const Text('Save Meal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}