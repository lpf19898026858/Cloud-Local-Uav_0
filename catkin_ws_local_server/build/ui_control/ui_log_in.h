/********************************************************************************
** Form generated from reading UI file 'log_in.ui'
**
** Created by: Qt User Interface Compiler version 5.12.8
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_LOG_IN_H
#define UI_LOG_IN_H

#include <QtCore/QVariant>
#include <QtWidgets/QApplication>
#include <QtWidgets/QLabel>
#include <QtWidgets/QLineEdit>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QRadioButton>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_log_in
{
public:
    QPushButton *log_in_pushButton;
    QLineEdit *object_id_lineEdit;
    QLabel *object_id_label;
    QRadioButton *local_network_radioButton;
    QRadioButton *global_network_radioButton;
    QLabel *info_label;

    void setupUi(QWidget *log_in)
    {
        if (log_in->objectName().isEmpty())
            log_in->setObjectName(QString::fromUtf8("log_in"));
        log_in->resize(934, 590);
        log_in_pushButton = new QPushButton(log_in);
        log_in_pushButton->setObjectName(QString::fromUtf8("log_in_pushButton"));
        log_in_pushButton->setGeometry(QRect(300, 370, 231, 61));
        QFont font;
        font.setPointSize(20);
        log_in_pushButton->setFont(font);
        object_id_lineEdit = new QLineEdit(log_in);
        object_id_lineEdit->setObjectName(QString::fromUtf8("object_id_lineEdit"));
        object_id_lineEdit->setGeometry(QRect(320, 260, 191, 61));
        object_id_label = new QLabel(log_in);
        object_id_label->setObjectName(QString::fromUtf8("object_id_label"));
        object_id_label->setGeometry(QRect(210, 270, 101, 41));
        QFont font1;
        font1.setPointSize(14);
        object_id_label->setFont(font1);
        local_network_radioButton = new QRadioButton(log_in);
        local_network_radioButton->setObjectName(QString::fromUtf8("local_network_radioButton"));
        local_network_radioButton->setGeometry(QRect(570, 260, 141, 20));
        QFont font2;
        font2.setPointSize(11);
        local_network_radioButton->setFont(font2);
        global_network_radioButton = new QRadioButton(log_in);
        global_network_radioButton->setObjectName(QString::fromUtf8("global_network_radioButton"));
        global_network_radioButton->setGeometry(QRect(570, 300, 151, 20));
        global_network_radioButton->setFont(font2);
        info_label = new QLabel(log_in);
        info_label->setObjectName(QString::fromUtf8("info_label"));
        info_label->setGeometry(QRect(260, 60, 481, 151));
        info_label->setFont(font2);

        retranslateUi(log_in);

        QMetaObject::connectSlotsByName(log_in);
    } // setupUi

    void retranslateUi(QWidget *log_in)
    {
        log_in->setWindowTitle(QApplication::translate("log_in", "Form", nullptr));
        log_in_pushButton->setText(QApplication::translate("log_in", "log in", nullptr));
        object_id_label->setText(QApplication::translate("log_in", "ObjectID:", nullptr));
        local_network_radioButton->setText(QApplication::translate("log_in", "Local_Network", nullptr));
        global_network_radioButton->setText(QApplication::translate("log_in", "global_network", nullptr));
        info_label->setText(QApplication::translate("log_in", "Please Input the objectID and select the type of network...", nullptr));
    } // retranslateUi

};

namespace Ui {
    class log_in: public Ui_log_in {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_LOG_IN_H
