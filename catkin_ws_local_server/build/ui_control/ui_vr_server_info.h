/********************************************************************************
** Form generated from reading UI file 'vr_server_info.ui'
**
** Created by: Qt User Interface Compiler version 5.12.8
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_VR_SERVER_INFO_H
#define UI_VR_SERVER_INFO_H

#include <QtCore/QVariant>
#include <QtWidgets/QApplication>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_vr_server_info
{
public:

    void setupUi(QWidget *vr_server_info)
    {
        if (vr_server_info->objectName().isEmpty())
            vr_server_info->setObjectName(QString::fromUtf8("vr_server_info"));
        vr_server_info->resize(799, 557);

        retranslateUi(vr_server_info);

        QMetaObject::connectSlotsByName(vr_server_info);
    } // setupUi

    void retranslateUi(QWidget *vr_server_info)
    {
        vr_server_info->setWindowTitle(QApplication::translate("vr_server_info", "Form", nullptr));
    } // retranslateUi

};

namespace Ui {
    class vr_server_info: public Ui_vr_server_info {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_VR_SERVER_INFO_H
