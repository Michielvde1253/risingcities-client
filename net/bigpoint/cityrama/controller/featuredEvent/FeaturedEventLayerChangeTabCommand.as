package net.bigpoint.cityrama.controller.featuredEvent
{
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedLayerTabProxy;
   import net.bigpoint.cityrama.view.cityWheel.FeaturedEventCityWheelMediator;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventLayer;
   import net.bigpoint.cityrama.view.mysteryBuilding.FeaturedEventMysteryMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FeaturedEventLayerChangeTabCommand extends SimpleCommand
   {
      public function FeaturedEventLayerChangeTabCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:FeaturedLayerTabProxy = facade.retrieveProxy(FeaturedLayerTabProxy.NAME) as FeaturedLayerTabProxy;
         var _loc3_:FeaturedEventCityWheelMediator = facade.retrieveMediator(FeaturedEventCityWheelMediator.NAME) as FeaturedEventCityWheelMediator;
         var _loc4_:FeaturedEventMysteryMediator = facade.retrieveMediator(FeaturedEventMysteryMediator.NAME) as FeaturedEventMysteryMediator;
         var _loc5_:FeaturedEventLayer = param1.getBody() as FeaturedEventLayer;
         if(_loc5_)
         {
            §§push(_loc2_.selectedIndex);
            if(_loc7_ || Boolean(param1))
            {
               var _loc6_:* = §§pop();
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  §§push(FeaturedLayerTabProxy.CITYWHEEL_TAB_INDEX);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     §§push(_loc6_);
                     if(!(_loc8_ && Boolean(param1)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc8_ && Boolean(param1)))
                           {
                              §§push(0);
                              if(_loc8_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(FeaturedLayerTabProxy.MYSTERY_TAB_INDEX);
                           if(_loc7_)
                           {
                           }
                        }
                        addr192:
                     }
                     addr183:
                     if(§§pop() !== §§pop())
                     {
                        §§push(2);
                     }
                     §§goto(addr192);
                  }
                  §§goto(addr183);
                  §§push(_loc6_);
               }
               §§push(1);
               if(_loc7_)
               {
               }
               §§goto(addr192);
            }
            switch(§§pop())
            {
               case 0:
                  if(!_loc3_)
                  {
                     if(!_loc8_)
                     {
                        _loc3_ = new FeaturedEventCityWheelMediator(_loc5_);
                        if(_loc7_)
                        {
                           facade.registerMediator(_loc3_);
                        }
                     }
                     addr118:
                     _loc4_.init();
                     if(_loc7_)
                     {
                        addr122:
                     }
                     break;
                  }
                  if(_loc4_)
                  {
                     if(!_loc8_)
                     {
                        facade.removeMediator(FeaturedEventMysteryMediator.NAME);
                        if(_loc7_)
                        {
                        }
                        break;
                     }
                     addr81:
                     _loc4_ = new FeaturedEventMysteryMediator(_loc5_);
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        facade.registerMediator(_loc4_);
                     }
                     if(_loc3_)
                     {
                        if(!(_loc8_ && Boolean(this)))
                        {
                           facade.removeMediator(FeaturedEventCityWheelMediator.NAME);
                           if(_loc8_)
                           {
                           }
                           break;
                        }
                     }
                     §§goto(addr118);
                     §§goto(addr122);
                  }
                  _loc3_.init();
                  if(_loc7_)
                  {
                     break;
                  }
                  §§goto(addr122);
                  break;
               case 1:
                  if(!_loc4_)
                  {
                     if(!_loc8_)
                     {
                        §§goto(addr81);
                     }
                     §§goto(addr118);
                  }
                  §§goto(addr81);
            }
         }
      }
   }
}

