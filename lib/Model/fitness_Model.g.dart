// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fitness_Model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class FitnessModelAdapter extends TypeAdapter<FitnessModel> {
  @override
  final int typeId = 0;

  @override
  FitnessModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FitnessModel(
      exersice: fields[0] as int,
      duration: fields[1] as int,
      step: fields[2] as int,
      calories: fields[3] as int,
      date: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, FitnessModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.exersice)
      ..writeByte(1)
      ..write(obj.duration)
      ..writeByte(2)
      ..write(obj.step)
      ..writeByte(3)
      ..write(obj.calories)
      ..writeByte(4)
      ..write(obj.date);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FitnessModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
