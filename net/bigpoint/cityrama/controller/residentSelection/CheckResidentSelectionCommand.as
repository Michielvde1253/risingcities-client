package net.bigpoint.cityrama.controller.residentSelection
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CheckResidentSelectionCommand extends SimpleCommand implements ICommand
   {
      public function CheckResidentSelectionCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:* = null;
         var _loc2_:ResidentialFieldObject = param1.getBody() as ResidentialFieldObject;
         var _loc3_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(!_loc5_)
         {
            if(_loc3_.moreThanOnePopulationTypeEnabled)
            {
               if(!_loc5_)
               {
                  sendNotification(ApplicationNotificationConstants.OPEN_RESIDENT_SELECTION,_loc2_);
                  if(_loc6_ || Boolean(param1))
                  {
                  }
               }
               addr114:
               sendNotification(ApplicationNotificationConstants.RESIDENT_SELECTED,{
                  "type":_loc4_,
                  "resident":_loc2_
               });
            }
            else
            {
               §§push(ServerResConst.RESOURCE_WORKERS);
               if(_loc6_)
               {
                  §§push(§§pop());
                  if(_loc6_ || Boolean(this))
                  {
                     _loc4_ = §§pop();
                     if(_loc6_)
                     {
                     }
                  }
               }
               addr106:
               _loc4_ = §§pop();
               if(!(_loc5_ && Boolean(param1)))
               {
                  §§goto(addr114);
               }
            }
            §§goto(addr123);
         }
         if(_loc2_.billboardObjectVo.configPlayfieldItemVo.residents.length > 1)
         {
            if(!_loc5_)
            {
               _loc2_.billboardObjectVo.configPlayfieldItemVo.residents.sort(ArchitecturalBookProxy.sortResidents);
               if(_loc6_)
               {
                  §§goto(addr106);
                  §§push(_loc2_.billboardObjectVo.configPlayfieldItemVo.residents[0].type);
               }
            }
            addr123:
            return;
         }
         §§goto(addr114);
      }
   }
}

