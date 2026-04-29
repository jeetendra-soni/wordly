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
                // List of 5 words
                val ids = arrayOf(
                    intArrayOf(R.id.word_1, R.id.meaning_1),
                    intArrayOf(R.id.word_2, R.id.meaning_2),
                    intArrayOf(R.id.word_3, R.id.meaning_3),
                    intArrayOf(R.id.word_4, R.id.meaning_4),
                    intArrayOf(R.id.word_5, R.id.meaning_5)
                )

                for (i in 0 until 5) {
                    val wordText = widgetData.getString("word_${i + 1}", "")
                    val meaningText = widgetData.getString("meaning_${i + 1}", "")
                    
                    setTextViewText(ids[i][0], wordText)
                    setTextViewText(ids[i][1], meaningText)
                }
            }
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}