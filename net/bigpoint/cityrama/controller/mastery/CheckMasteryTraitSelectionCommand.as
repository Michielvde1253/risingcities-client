package net.bigpoint.cityrama.controller.mastery
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.PlayfieldInteractiveProxy;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryBonusDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ResidentialFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.BillboardObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CheckMasteryTraitSelectionCommand extends SimpleCommand implements ICommand
   {
      public function CheckMasteryTraitSelectionCommand()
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
         var _loc4_:MasteryBonusDTO = null;
         var _loc2_:PlayfieldInteractiveProxy = PlayfieldInteractiveProxy(facade.retrieveProxy(PlayfieldInteractiveProxy.NAME));
         if(!_loc5_)
         {
            addr61:
            §§push(_loc2_.clickObject);
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(§§pop() == null);
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§pop();
                        if(_loc6_ || Boolean(_loc2_))
                        {
                        }
                        §§goto(addr69);
                     }
                  }
                  §§goto(addr66);
               }
               addr65:
               addr66:
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     addr69:
                     return;
                  }
               }
               var _loc3_:BillboardObject = BillboardObject(_loc2_.clickObject);
               if(_loc6_)
               {
                  if(_loc3_.billboardObjectVo.isReadyForMasteryTraitSelection)
                  {
                  }
                  §§goto(addr110);
               }
               _loc4_ = (_loc3_ as ResidentialFieldObject).residentialFieldObjectVo.buildingDTO.currentMasteryBonus;
               if(_loc6_ || Boolean(param1))
               {
                  facade.sendNotification(ApplicationNotificationConstants.OPEN_MASTERY_TRAIT_SELECTION_LAYER,_loc4_.configBonusId);
               }
               addr110:
               return;
               §§push(!§§pop());
            }
            §§push(§§pop() is ResidentialFieldObject);
            if(!_loc5_)
            {
               §§goto(addr65);
            }
            §§goto(addr66);
         }
         §§goto(addr61);
         §§push(_loc2_.clickObject);
      }
   }
}

