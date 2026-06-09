using { sap.capire.incidents as my } from '../db/schema'; // Importa el namespace definido en schema.cds y le asigna el alias "my"

/**
 * Service used by support personnel, i.e. the incidents' processors. // Servicio utilizado por los usuarios de soporte
 */
service ProcessorService { // Define el servicio OData ProcessorService

    entity Incidents as projection on my.Incidents; // Expone la entidad Incidents del modelo de datos

    @readonly // La entidad solo puede consultarse (sin INSERT, UPDATE o DELETE)
    entity Customers as projection on my.Customers; // Expone Customers en modo solo lectura
}

annotate ProcessorService.Incidents with @odata.draft.enabled; // Activa Draft Handling para Incidents (borradores de Fiori Elements)

annotate ProcessorService with @(requires: 'support'); // Solo usuarios con rol "support" pueden acceder al servicio

/**
 * Service used by administrators to manage customers and incidents. // Servicio utilizado por administradores
 */
service AdminService { // Define el servicio OData AdminService

    entity Customers as projection on my.Customers; // Expone Customers con acceso completo

    entity Incidents as projection on my.Incidents; // Expone Incidents con acceso completo
}

annotate AdminService with @(requires: 'admin'); // Solo usuarios con rol "admin" pueden acceder al servicio
