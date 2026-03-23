#include "adasdatamodel.h"
#include <QDebug>

struct ObstacleInfo
{
    int x;
    int y;
    const char* url;
};

#define MAX_TYPE 7
#define MAX_RANGE_LEVEL 3

const struct ObstacleInfo obstacles[MAX_TYPE*MAX_RANGE_LEVEL+1]= {
    {0, 0, ""},
    {936, 242, "qrc:/images/adas/bicycle1.png"}, //bicycle <30
    {938, 240, "qrc:/images/adas/bicycle2.png"}, //bicycle <80
    {942, 235, "qrc:/images/adas/bicycle3.png"}, //bicycle <180
    {905, 210, "qrc:/images/adas/bus1.png"}, //bus < 30
    {918, 235, "qrc:/images/adas/bus2.png"}, //bus < 80
    {927, 230, "qrc:/images/adas/bus3.png"}, //bus < 180
    {920, 270, "qrc:/images/adas/car1.png"}, //car < 30
    {929, 276, "qrc:/images/adas/car2.png"}, //car < 80
    {935, 259, "qrc:/images/adas/car3.png"}, //car < 180
    {936, 252, "qrc:/images/adas/motorcycle1.png"}, //motorcycle < 30
    {942, 254, "qrc:/images/adas/motorcycle2.png"}, //motorcycle < 80
    {944, 244, "qrc:/images/adas/motorcycle3.png"}, //motorcycle < 180
    {928, 264, "qrc:/images/adas/person1.png"}, //person < 30
    {932, 262, "qrc:/images/adas/person2.png"}, //person < 80
    {942, 254, "qrc:/images/adas/person3.png"}, //person < 180
    {912, 218, "qrc:/images/adas/truck1.png"}, //truck < 30
    {920, 226, "qrc:/images/adas/truck2.png"}, //truck < 80
    {934, 226, "qrc:/images/adas/truck3.png"}, //truck < 180
    {920, 288, "qrc:/images/adas/unkown1.png"}, //unkown < 30
    {932, 288, "qrc:/images/adas/unkown2.png"}, //unkown < 80
    {938, 270, "qrc:/images/adas/unkown3.png"} //unkown < 180
};

AdasDataModel::AdasDataModel(int updateInterval, QObject *parent)
    : DataModel{updateInterval, parent},
      m_wait(true),
      m_count(1)
{
}

void AdasDataModel::updateData()
{
    if (m_wait) {
        m_wait = false;
    } else {
        m_count++;
        m_wait = true;
    }
    if (m_count > MAX_TYPE*MAX_RANGE_LEVEL) {
        m_count = 1;
    }
    qDebug() << "AdasDataModel updateData m_count = " << m_count;
    emit adas_obstacle_xChanged();
    emit adas_obstacle_yChanged();
    emit adas_obstacle_imageChanged();
    emit adas_obstacle_onChanged();
}

DATA_PROPERTY_IMPLEMENT(AdasDataModel, adas_obstacle_on, bool)
{
    qDebug() << "AdasDataModel: adas_obstacle_on = " << !m_wait;
    return !m_wait;
}

DATA_PROPERTY_IMPLEMENT(AdasDataModel, adas_obstacle_x, int)
{
    qDebug() << "AdasDataModel: adas_obstacle_x = " << obstacles[m_count].x;
    return obstacles[m_count].x;
}

DATA_PROPERTY_IMPLEMENT(AdasDataModel, adas_obstacle_y, int)
{
    qDebug() << "AdasDataModel: adas_obstacle_y = " << obstacles[m_count].y;
    return obstacles[m_count].y;
}

DATA_PROPERTY_IMPLEMENT(AdasDataModel, adas_obstacle_image, QString)
{
    qDebug() << "AdasDataModel: adas_obstacle_image = " << QString(obstacles[m_count].url);
    return QString(obstacles[m_count].url);
}
