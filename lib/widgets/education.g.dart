// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EducationAdapter extends TypeAdapter<Education> {
  @override
  final int typeId = 0;

  @override
  Education read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Education(
      school: fields[0] as String,
      qualification: fields[1] as String,
      sDate: fields[2] as DateTime,
      eDate: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Education obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.school)
      ..writeByte(1)
      ..write(obj.qualification)
      ..writeByte(2)
      ..write(obj.sDate)
      ..writeByte(3)
      ..write(obj.eDate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EducationAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
