#ifndef GAUGEDATAMODEL_H
#define GAUGEDATAMODEL_H

#include "datamodel.h"
#include <QString>

class GaugeDataModel : public DataModel
{
    Q_OBJECT

public:
    explicit GaugeDataModel(int updateInterval = 200, QObject *parent = nullptr);

protected:
    void updateData() override;

    DATA_PROPERTY_DEFINE(gauge_ESP_VehicleSpeed, int)
    DATA_PROPERTY_DEFINE(gauge_EMS_EngineSpeed, double)
    DATA_PROPERTY_DEFINE(gauge_TCU_GearForDisplay, QString)

signals:
    CHANGED_SIGNAL_DEFINE(gauge_ESP_VehicleSpeed)
    CHANGED_SIGNAL_DEFINE(gauge_EMS_EngineSpeed)
    CHANGED_SIGNAL_DEFINE(gauge_TCU_GearForDisplay)
};

#endif // GAUGEDATAMODEL_H
