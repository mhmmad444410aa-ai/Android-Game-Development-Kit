package com.example.starter

import android.app.Application
import android.content.Context
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.layout.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.intPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.lifecycle.viewmodel.compose.viewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import java.io.IOException

private val Context.store by preferencesDataStore("starter")
internal fun nextCount(value: Int) = if (value == Int.MAX_VALUE) value else value + 1

class CounterRepository(context: Context) {
    private val store = context.applicationContext.store
    private val key = intPreferencesKey("count")
    val count = store.data.catch { if (it is IOException) emit(androidx.datastore.preferences.core.emptyPreferences()) else throw it }.map { it[key] ?: 0 }
    suspend fun increment() { store.edit { it[key] = nextCount(it[key] ?: 0) } }
    suspend fun reset() { store.edit { it[key] = 0 } }
}

class CounterViewModel(app: Application) : AndroidViewModel(app) {
    private val repository = CounterRepository(app)
    val count = repository.count.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), 0)
    fun increment() { viewModelScope.launch { repository.increment() } }
    fun reset() { viewModelScope.launch { repository.reset() } }
}

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent { MaterialTheme { Home() } }
    }
}

@Composable
fun Home(vm: CounterViewModel = viewModel()) {
    val count by vm.count.collectAsStateWithLifecycle()
    Scaffold { padding ->
        Column(Modifier.fillMaxSize().padding(padding).padding(24.dp),
            horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
            Text(stringResource(R.string.app_name), style = MaterialTheme.typography.headlineMedium)
            Spacer(Modifier.height(24.dp))
            Text(count.toString(), style = MaterialTheme.typography.displayLarge)
            Spacer(Modifier.height(16.dp))
            Button(onClick = vm::increment) { Text(stringResource(R.string.increment)) }
            OutlinedButton(onClick = vm::reset) { Text(stringResource(R.string.reset)) }
        }
    }
}
