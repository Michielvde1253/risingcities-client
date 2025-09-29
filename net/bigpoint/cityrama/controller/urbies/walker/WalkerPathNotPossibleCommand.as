package net.bigpoint.cityrama.controller.urbies.walker
{
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.interfaces.IWalker;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import net.bigpoint.cityrama.model.urbies.vo.UrbieLifeVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.UrbieObject;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class WalkerPathNotPossibleCommand extends SimpleCommand
   {
      public function WalkerPathNotPossibleCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:IWalker = param1.getBody() as IWalker;
         var _loc3_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc4_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         var _loc5_:UrbieLifeVo = _loc3_.dictionary[_loc2_.id];
         var _loc6_:UrbieObject = _loc3_.urbieObjectDictionary[_loc2_.id];
         if(_loc6_)
         {
            if(!_loc8_)
            {
               _loc2_.resumePath();
               if(_loc8_)
               {
               }
               §§goto(addr69);
            }
            facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,_loc6_);
            if(!(_loc8_ && Boolean(this)))
            {
               addr69:
               §§push(null);
               if(_loc7_ || Boolean(_loc3_))
               {
                  _loc6_ = §§pop();
                  if(!_loc8_)
                  {
                     §§push(delete _loc3_.dictionary[_loc2_.id]);
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        §§pop();
                        addr116:
                        if(!_loc8_)
                        {
                           §§push(delete _loc3_.urbieObjectDictionary[_loc2_.id]);
                        }
                        _loc4_.pathwalkManager.walkerContainer.killWalker(_loc2_);
                     }
                     §§pop();
                     if(_loc7_ || Boolean(param1))
                     {
                        §§goto(addr116);
                     }
                  }
               }
               else
               {
                  addr128:
                  _loc6_ = §§pop();
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(delete _loc3_.dictionary[_loc2_.id]);
                     if(_loc7_)
                     {
                        §§pop();
                        addr172:
                        if(_loc7_ || Boolean(_loc2_))
                        {
                           §§push(delete _loc3_.urbieObjectDictionary[_loc2_.id]);
                        }
                        _loc4_.pathwalkManager.walkerContainer.killWalker(_loc2_);
                     }
                     §§pop();
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        §§goto(addr172);
                     }
                  }
               }
               return;
            }
            §§goto(addr128);
         }
         else
         {
            facade.sendNotification(ApplicationNotificationConstants.PLAYFIELD_REMOVE_ITEM,_loc6_);
         }
         §§goto(addr128);
         §§push(null);
      }
   }
}

