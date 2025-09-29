package net.bigpoint.cityrama.controller.infrastructure.heatmap
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.FieldBuildProxy;
   import net.bigpoint.cityrama.model.field.FieldMoveProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructure;
   import net.bigpoint.cityrama.model.field.interfaces.IEmergencyInfrastructureVO;
   import net.bigpoint.cityrama.view.field.SecurityGradeHeatMapMediator;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ListenMouseMoveForChangeHeatmapCommand extends SimpleCommand implements ICommand
   {
      public function ListenMouseMoveForChangeHeatmapCommand()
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
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc2_:IEmergencyInfrastructureVO = null;
         var _loc7_:FieldBuildProxy = null;
         var _loc8_:FieldMoveProxy = null;
         var _loc3_:ApplicationModeProxy = facade.retrieveProxy(ApplicationModeProxy.NAME) as ApplicationModeProxy;
         var _loc9_:* = _loc3_.mode;
         if(_loc11_ || Boolean(this))
         {
            §§push(ApplicationModeProxy.MODE_BUILD);
            if(!_loc10_)
            {
               §§push(_loc9_);
               if(!_loc10_)
               {
                  §§goto(addr130);
               }
               §§goto(addr129);
            }
            addr129:
            if(§§pop() === §§pop())
            {
               addr130:
               if(§§pop() === §§pop())
               {
                  if(_loc11_)
                  {
                  }
                  §§goto(addr143);
               }
               else
               {
                  §§push(ApplicationModeProxy.MODE_MOVE);
               }
               §§push(1);
               if(_loc11_ || Boolean(_loc2_))
               {
               }
               §§goto(addr143);
            }
            else
            {
               §§push(2);
            }
            addr143:
            switch(§§pop())
            {
               case 0:
                  _loc7_ = facade.retrieveProxy(FieldBuildProxy.NAME) as FieldBuildProxy;
                  §§push(_loc7_.billboardObjectToAdd);
                  if(!_loc10_)
                  {
                     if(§§pop() is IEmergencyInfrastructure)
                     {
                        §§goto(addr155);
                     }
                     addr62:
                     break;
                  }
                  _loc2_ = (§§pop() as IEmergencyInfrastructure).emergencyFieldObjectVo;
                  §§goto(addr62);
               case 1:
                  _loc8_ = facade.retrieveProxy(FieldMoveProxy.NAME) as FieldMoveProxy;
                  §§push(_loc8_.objectToMove);
                  if(!(_loc10_ && Boolean(param1)))
                  {
                     addr98:
                     if(§§pop() is IEmergencyInfrastructure)
                     {
                        §§push(_loc8_.objectToMove);
                     }
                     break;
                  }
                  _loc2_ = (§§pop() as IEmergencyInfrastructure).emergencyFieldObjectVo;
                  §§goto(addr98);
               default:
                  return;
            }
            if(_loc2_ == null)
            {
               if(_loc11_ || Boolean(this))
               {
                  addr155:
                  if(_loc11_ || Boolean(this))
                  {
                     §§push(_loc7_.billboardObjectToAdd);
                  }
                  return;
               }
            }
            var _loc4_:PlayfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
            var _loc5_:Point = _loc4_.mouseMatrixPoint;
            var _loc6_:SecurityGradeHeatMapMediator = facade.retrieveMediator(SecurityGradeHeatMapMediator.NAME) as SecurityGradeHeatMapMediator;
            _loc6_.updateSingleGradeProviderVisual(_loc5_,_loc2_.objectSize,_loc2_.listOfModifiedGrades,true);
            return;
            §§push(_loc9_);
         }
         §§push(0);
         if(_loc11_)
         {
         }
         §§goto(addr143);
      }
   }
}

