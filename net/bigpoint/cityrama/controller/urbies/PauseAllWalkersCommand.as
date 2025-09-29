package net.bigpoint.cityrama.controller.urbies
{
   import net.bigpoint.as3toolbox.pathwalkmanager.walker.objects.SimpleWalker;
   import net.bigpoint.cityrama.model.urbies.PathWalkProxy;
   import net.bigpoint.cityrama.model.urbies.UrbiesLifeProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PauseAllWalkersCommand extends SimpleCommand
   {
      public function PauseAllWalkersCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc4_:* = NaN;
         var _loc5_:* = NaN;
         var _loc6_:SimpleWalker = null;
         var _loc2_:UrbiesLifeProxy = facade.retrieveProxy(UrbiesLifeProxy.NAME) as UrbiesLifeProxy;
         var _loc3_:PathWalkProxy = facade.retrieveProxy(PathWalkProxy.NAME) as PathWalkProxy;
         if(!(_loc10_ && Boolean(_loc3_)))
         {
            if(_loc3_)
            {
               if(_loc9_ || Boolean(param1))
               {
                  §§push(0);
                  if(!_loc10_)
                  {
                     §§push(§§pop());
                     if(!(_loc10_ && Boolean(_loc3_)))
                     {
                        _loc4_ = §§pop();
                        if(_loc9_)
                        {
                           §§push(0);
                           if(!(_loc10_ && Boolean(_loc2_)))
                           {
                              §§push(§§pop());
                           }
                        }
                     }
                     _loc5_ = §§pop();
                     if(_loc10_ && Boolean(param1))
                     {
                     }
                  }
                  addr101:
                  for each(_loc6_ in _loc3_.pathwalkManager.walkerContainer.walkers)
                  {
                     _loc6_.pausePath();
                  }
               }
               _loc3_.allPaused = true;
            }
            return;
         }
         §§goto(addr101);
         §§push(0);
      }
   }
}

