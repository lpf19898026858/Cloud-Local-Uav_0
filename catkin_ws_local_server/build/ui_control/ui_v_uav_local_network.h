/********************************************************************************
** Form generated from reading UI file 'v_uav_local_network.ui'
**
** Created by: Qt User Interface Compiler version 5.12.8
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_V_UAV_LOCAL_NETWORK_H
#define UI_V_UAV_LOCAL_NETWORK_H

#include <QtCore/QVariant>
#include <QtWidgets/QApplication>
#include <QtWidgets/QLabel>
#include <QtWidgets/QLineEdit>
#include <QtWidgets/QMainWindow>
#include <QtWidgets/QMenuBar>
#include <QtWidgets/QPlainTextEdit>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QStatusBar>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_v_uav_local_network
{
public:
    QWidget *centralwidget;
    QPushButton *v_uav_0_link_button;
    QLabel *v_uav_0_ref_z_label;
    QLineEdit *v_uav_0_ref_x_edit;
    QLabel *v_uav_0_current_y_label;
    QPushButton *v_uav_0_ref_pub_button;
    QLabel *v_uav_0_camera_image;
    QLabel *v_uav_0_current_y;
    QPushButton *v_uav_0_disconnect_button;
    QLabel *v_uav_0_label_3;
    QPushButton *v_uav_0_init_button;
    QLabel *v_uav_0_camera_label;
    QLabel *v_uav_0_current_z_label;
    QLabel *v_uav_0_label;
    QLabel *v_uav_0_current_position_label;
    QLineEdit *v_uav_0_ref_height_edit;
    QPushButton *v_uav_0_takeoff_button;
    QLabel *v_uav_0_current_z;
    QPushButton *v_uav_0_land_button;
    QLineEdit *v_uav_0_mission_id_edit;
    QLabel *v_uav_0_current_x;
    QLabel *v_uav_0_mission_label;
    QPushButton *v_uav_0_camera_open_button;
    QPushButton *v_uav_0_mission_start_button;
    QLabel *v_uav_0_mission_id_label;
    QLabel *v_uav_0_current_x_label;
    QPushButton *v_uav_0_camera_close_button;
    QLineEdit *v_uav_0_ref_z_edit;
    QLabel *v_uav_0_current_position_label_2;
    QLabel *v_uav_0_ref_x_label;
    QLabel *v_uav_0_ref_height_label;
    QLabel *v_uav_0_ref_y_label;
    QLineEdit *v_uav_0_ref_y_edit;
    QLineEdit *v_uav_0_ref_nlp_command;
    QPushButton *v_uav_0_send_command_button;
    QPlainTextEdit *feedback_text_edit;
    QMenuBar *menubar;
    QStatusBar *statusbar;

    void setupUi(QMainWindow *v_uav_local_network)
    {
        if (v_uav_local_network->objectName().isEmpty())
            v_uav_local_network->setObjectName(QString::fromUtf8("v_uav_local_network"));
        v_uav_local_network->resize(893, 699);
        centralwidget = new QWidget(v_uav_local_network);
        centralwidget->setObjectName(QString::fromUtf8("centralwidget"));
        v_uav_0_link_button = new QPushButton(centralwidget);
        v_uav_0_link_button->setObjectName(QString::fromUtf8("v_uav_0_link_button"));
        v_uav_0_link_button->setGeometry(QRect(30, 110, 80, 22));
        v_uav_0_ref_z_label = new QLabel(centralwidget);
        v_uav_0_ref_z_label->setObjectName(QString::fromUtf8("v_uav_0_ref_z_label"));
        v_uav_0_ref_z_label->setGeometry(QRect(580, 130, 21, 20));
        v_uav_0_ref_x_edit = new QLineEdit(centralwidget);
        v_uav_0_ref_x_edit->setObjectName(QString::fromUtf8("v_uav_0_ref_x_edit"));
        v_uav_0_ref_x_edit->setGeometry(QRect(610, 50, 113, 22));
        v_uav_0_current_y_label = new QLabel(centralwidget);
        v_uav_0_current_y_label->setObjectName(QString::fromUtf8("v_uav_0_current_y_label"));
        v_uav_0_current_y_label->setGeometry(QRect(742, 340, 21, 20));
        v_uav_0_ref_pub_button = new QPushButton(centralwidget);
        v_uav_0_ref_pub_button->setObjectName(QString::fromUtf8("v_uav_0_ref_pub_button"));
        v_uav_0_ref_pub_button->setGeometry(QRect(738, 70, 80, 22));
        v_uav_0_camera_image = new QLabel(centralwidget);
        v_uav_0_camera_image->setObjectName(QString::fromUtf8("v_uav_0_camera_image"));
        v_uav_0_camera_image->setGeometry(QRect(150, 150, 391, 231));
        v_uav_0_camera_image->setFrameShape(QFrame::WinPanel);
        v_uav_0_current_y = new QLabel(centralwidget);
        v_uav_0_current_y->setObjectName(QString::fromUtf8("v_uav_0_current_y"));
        v_uav_0_current_y->setGeometry(QRect(770, 340, 91, 20));
        v_uav_0_disconnect_button = new QPushButton(centralwidget);
        v_uav_0_disconnect_button->setObjectName(QString::fromUtf8("v_uav_0_disconnect_button"));
        v_uav_0_disconnect_button->setGeometry(QRect(30, 140, 80, 22));
        v_uav_0_label_3 = new QLabel(centralwidget);
        v_uav_0_label_3->setObjectName(QString::fromUtf8("v_uav_0_label_3"));
        v_uav_0_label_3->setGeometry(QRect(30, 80, 71, 20));
        v_uav_0_init_button = new QPushButton(centralwidget);
        v_uav_0_init_button->setObjectName(QString::fromUtf8("v_uav_0_init_button"));
        v_uav_0_init_button->setGeometry(QRect(760, 530, 80, 22));
        v_uav_0_camera_label = new QLabel(centralwidget);
        v_uav_0_camera_label->setObjectName(QString::fromUtf8("v_uav_0_camera_label"));
        v_uav_0_camera_label->setGeometry(QRect(40, 230, 91, 31));
        v_uav_0_current_z_label = new QLabel(centralwidget);
        v_uav_0_current_z_label->setObjectName(QString::fromUtf8("v_uav_0_current_z_label"));
        v_uav_0_current_z_label->setGeometry(QRect(742, 380, 21, 20));
        v_uav_0_label = new QLabel(centralwidget);
        v_uav_0_label->setObjectName(QString::fromUtf8("v_uav_0_label"));
        v_uav_0_label->setGeometry(QRect(40, 20, 61, 51));
        v_uav_0_label->setTextFormat(Qt::RichText);
        v_uav_0_label->setPixmap(QPixmap(QString::fromUtf8(":/images/uav.jpeg")));
        v_uav_0_label->setScaledContents(true);
        v_uav_0_current_position_label = new QLabel(centralwidget);
        v_uav_0_current_position_label->setObjectName(QString::fromUtf8("v_uav_0_current_position_label"));
        v_uav_0_current_position_label->setGeometry(QRect(720, 250, 131, 31));
        v_uav_0_ref_height_edit = new QLineEdit(centralwidget);
        v_uav_0_ref_height_edit->setObjectName(QString::fromUtf8("v_uav_0_ref_height_edit"));
        v_uav_0_ref_height_edit->setGeometry(QRect(460, 50, 81, 22));
        v_uav_0_takeoff_button = new QPushButton(centralwidget);
        v_uav_0_takeoff_button->setObjectName(QString::fromUtf8("v_uav_0_takeoff_button"));
        v_uav_0_takeoff_button->setGeometry(QRect(308, 50, 80, 22));
        v_uav_0_current_z = new QLabel(centralwidget);
        v_uav_0_current_z->setObjectName(QString::fromUtf8("v_uav_0_current_z"));
        v_uav_0_current_z->setGeometry(QRect(770, 380, 91, 20));
        v_uav_0_land_button = new QPushButton(centralwidget);
        v_uav_0_land_button->setObjectName(QString::fromUtf8("v_uav_0_land_button"));
        v_uav_0_land_button->setGeometry(QRect(308, 90, 80, 22));
        v_uav_0_mission_id_edit = new QLineEdit(centralwidget);
        v_uav_0_mission_id_edit->setObjectName(QString::fromUtf8("v_uav_0_mission_id_edit"));
        v_uav_0_mission_id_edit->setGeometry(QRect(770, 470, 81, 22));
        v_uav_0_current_x = new QLabel(centralwidget);
        v_uav_0_current_x->setObjectName(QString::fromUtf8("v_uav_0_current_x"));
        v_uav_0_current_x->setGeometry(QRect(768, 300, 91, 20));
        v_uav_0_mission_label = new QLabel(centralwidget);
        v_uav_0_mission_label->setObjectName(QString::fromUtf8("v_uav_0_mission_label"));
        v_uav_0_mission_label->setGeometry(QRect(710, 430, 131, 31));
        v_uav_0_camera_open_button = new QPushButton(centralwidget);
        v_uav_0_camera_open_button->setObjectName(QString::fromUtf8("v_uav_0_camera_open_button"));
        v_uav_0_camera_open_button->setGeometry(QRect(560, 230, 80, 22));
        v_uav_0_mission_start_button = new QPushButton(centralwidget);
        v_uav_0_mission_start_button->setObjectName(QString::fromUtf8("v_uav_0_mission_start_button"));
        v_uav_0_mission_start_button->setGeometry(QRect(760, 570, 80, 22));
        v_uav_0_mission_id_label = new QLabel(centralwidget);
        v_uav_0_mission_id_label->setObjectName(QString::fromUtf8("v_uav_0_mission_id_label"));
        v_uav_0_mission_id_label->setGeometry(QRect(700, 470, 71, 20));
        v_uav_0_current_x_label = new QLabel(centralwidget);
        v_uav_0_current_x_label->setObjectName(QString::fromUtf8("v_uav_0_current_x_label"));
        v_uav_0_current_x_label->setGeometry(QRect(740, 300, 21, 20));
        v_uav_0_camera_close_button = new QPushButton(centralwidget);
        v_uav_0_camera_close_button->setObjectName(QString::fromUtf8("v_uav_0_camera_close_button"));
        v_uav_0_camera_close_button->setGeometry(QRect(560, 280, 80, 22));
        v_uav_0_ref_z_edit = new QLineEdit(centralwidget);
        v_uav_0_ref_z_edit->setObjectName(QString::fromUtf8("v_uav_0_ref_z_edit"));
        v_uav_0_ref_z_edit->setGeometry(QRect(610, 130, 113, 22));
        v_uav_0_current_position_label_2 = new QLabel(centralwidget);
        v_uav_0_current_position_label_2->setObjectName(QString::fromUtf8("v_uav_0_current_position_label_2"));
        v_uav_0_current_position_label_2->setGeometry(QRect(520, 10, 131, 31));
        v_uav_0_ref_x_label = new QLabel(centralwidget);
        v_uav_0_ref_x_label->setObjectName(QString::fromUtf8("v_uav_0_ref_x_label"));
        v_uav_0_ref_x_label->setGeometry(QRect(578, 50, 21, 20));
        v_uav_0_ref_height_label = new QLabel(centralwidget);
        v_uav_0_ref_height_label->setObjectName(QString::fromUtf8("v_uav_0_ref_height_label"));
        v_uav_0_ref_height_label->setGeometry(QRect(430, 50, 21, 20));
        v_uav_0_ref_y_label = new QLabel(centralwidget);
        v_uav_0_ref_y_label->setObjectName(QString::fromUtf8("v_uav_0_ref_y_label"));
        v_uav_0_ref_y_label->setGeometry(QRect(580, 90, 21, 20));
        v_uav_0_ref_y_edit = new QLineEdit(centralwidget);
        v_uav_0_ref_y_edit->setObjectName(QString::fromUtf8("v_uav_0_ref_y_edit"));
        v_uav_0_ref_y_edit->setGeometry(QRect(610, 90, 113, 22));
        v_uav_0_ref_nlp_command = new QLineEdit(centralwidget);
        v_uav_0_ref_nlp_command->setObjectName(QString::fromUtf8("v_uav_0_ref_nlp_command"));
        v_uav_0_ref_nlp_command->setGeometry(QRect(30, 400, 371, 22));
        v_uav_0_send_command_button = new QPushButton(centralwidget);
        v_uav_0_send_command_button->setObjectName(QString::fromUtf8("v_uav_0_send_command_button"));
        v_uav_0_send_command_button->setGeometry(QRect(420, 400, 80, 22));
        feedback_text_edit = new QPlainTextEdit(centralwidget);
        feedback_text_edit->setObjectName(QString::fromUtf8("feedback_text_edit"));
        feedback_text_edit->setGeometry(QRect(30, 440, 471, 181));
        v_uav_local_network->setCentralWidget(centralwidget);
        menubar = new QMenuBar(v_uav_local_network);
        menubar->setObjectName(QString::fromUtf8("menubar"));
        menubar->setGeometry(QRect(0, 0, 893, 28));
        v_uav_local_network->setMenuBar(menubar);
        statusbar = new QStatusBar(v_uav_local_network);
        statusbar->setObjectName(QString::fromUtf8("statusbar"));
        v_uav_local_network->setStatusBar(statusbar);

        retranslateUi(v_uav_local_network);

        QMetaObject::connectSlotsByName(v_uav_local_network);
    } // setupUi

    void retranslateUi(QMainWindow *v_uav_local_network)
    {
        v_uav_local_network->setWindowTitle(QApplication::translate("v_uav_local_network", "MainWindow", nullptr));
        v_uav_0_link_button->setText(QApplication::translate("v_uav_local_network", "Link", nullptr));
        v_uav_0_ref_z_label->setText(QApplication::translate("v_uav_local_network", "Z:", nullptr));
        v_uav_0_current_y_label->setText(QApplication::translate("v_uav_local_network", "Y:", nullptr));
        v_uav_0_ref_pub_button->setText(QApplication::translate("v_uav_local_network", "Pub", nullptr));
        v_uav_0_camera_image->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\">camera</p></body></html>", nullptr));
        v_uav_0_current_y->setText(QApplication::translate("v_uav_local_network", "0.00", nullptr));
        v_uav_0_disconnect_button->setText(QApplication::translate("v_uav_local_network", "Disconnect", nullptr));
        v_uav_0_label_3->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\"><span style=\" font-weight:600; color:#00ff00;\">V_UAV_0</span></p></body></html>", nullptr));
        v_uav_0_init_button->setText(QApplication::translate("v_uav_local_network", "Init", nullptr));
        v_uav_0_camera_label->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\"><span style=\" font-weight:600;\">Camera</span></p></body></html>", nullptr));
        v_uav_0_current_z_label->setText(QApplication::translate("v_uav_local_network", "Z:", nullptr));
        v_uav_0_label->setText(QString());
        v_uav_0_current_position_label->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\"><span style=\" font-weight:600;\">Current Position</span></p></body></html>", nullptr));
        v_uav_0_takeoff_button->setText(QApplication::translate("v_uav_local_network", "Take Off", nullptr));
        v_uav_0_current_z->setText(QApplication::translate("v_uav_local_network", "0.00", nullptr));
        v_uav_0_land_button->setText(QApplication::translate("v_uav_local_network", "Land", nullptr));
        v_uav_0_mission_id_edit->setText(QApplication::translate("v_uav_local_network", "0", nullptr));
        v_uav_0_current_x->setText(QApplication::translate("v_uav_local_network", "0.00", nullptr));
        v_uav_0_mission_label->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\"><span style=\" font-weight:600;\">Mission</span></p></body></html>", nullptr));
        v_uav_0_camera_open_button->setText(QApplication::translate("v_uav_local_network", "Open", nullptr));
        v_uav_0_mission_start_button->setText(QApplication::translate("v_uav_local_network", "Start", nullptr));
        v_uav_0_mission_id_label->setText(QApplication::translate("v_uav_local_network", "Mission ID:", nullptr));
        v_uav_0_current_x_label->setText(QApplication::translate("v_uav_local_network", "X:", nullptr));
        v_uav_0_camera_close_button->setText(QApplication::translate("v_uav_local_network", "Close", nullptr));
        v_uav_0_current_position_label_2->setText(QApplication::translate("v_uav_local_network", "<html><head/><body><p align=\"center\"><span style=\" font-weight:600;\">Target Position</span></p></body></html>", nullptr));
        v_uav_0_ref_x_label->setText(QApplication::translate("v_uav_local_network", "X:", nullptr));
        v_uav_0_ref_height_label->setText(QApplication::translate("v_uav_local_network", "Z:", nullptr));
        v_uav_0_ref_y_label->setText(QApplication::translate("v_uav_local_network", "Y:", nullptr));
        v_uav_0_send_command_button->setText(QApplication::translate("v_uav_local_network", "Send", nullptr));
    } // retranslateUi

};

namespace Ui {
    class v_uav_local_network: public Ui_v_uav_local_network {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_V_UAV_LOCAL_NETWORK_H
