package com.example.wordly

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class WordWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.word_widget).apply {
                val title = widgetData.getString("title", "Word of the Day")
                val meaning = widgetData.getString("meaning", "Open the app to see today's word.")
                
                setTextViewText(R.id.widget_title, title)
                setTextViewText(R.id.widget_meaning, meaning)
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}