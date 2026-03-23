#ifndef GAUGEDATAMODEL_H
#define GAUGEDATAMODEL_H

#include <datamodel.h>
#include <QString>

class GaugeDataModel : public DataModel
{
    Q_OBJECT

public:
    explicit GaugeDataModel(int updateInterval = 50, QObject *parent = nullptr);

protected:
    void updateData() override;

    DATA_PROPERTY_DEFINE(gauge_ESP_VehicleSpeed, int)
    DATA_PROPERTY_DEFINE(gauge_EMS_EngineSpeed, double)
    DATA_PROPERTY_DEFINE(gauge_TCU_GearForDisplay, QString)

signals:
    CHANGED_SIGNAL_DEFINE(gauge_ESP_VehicleSpeed)
    CHANGED_SIGNAL_DEFINE(gauge_EMS_EngineSpeed)
    CHANGED_SIGNAL_DEFINE(gauge_TCU_GearForDisplay)

private:
    //for test
    unsigned int m_testvspeed;
    unsigned int m_testespeed;
    unsigned int m_gear_index;
    unsigned int m_count;
};

#endif // GAUGEDATAMODEL_H
