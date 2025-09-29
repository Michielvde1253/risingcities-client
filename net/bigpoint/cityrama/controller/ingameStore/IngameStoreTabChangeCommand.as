package net.bigpoint.cityrama.controller.ingameStore
{
   import net.bigpoint.cityrama.model.ingameStore.IngameStoreTabProxy;
   import net.bigpoint.cityrama.model.quest.VirtualTaskNotificationInterest;
   import net.bigpoint.cityrama.view.architectBook.ArchitectBookMediator;
   import net.bigpoint.cityrama.view.boosterpackstore.BoosterpackStoreMainMediator;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ImprovementStoreMainMediator;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class IngameStoreTabChangeCommand extends SimpleCommand implements ICommand
   {
      public function IngameStoreTabChangeCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc4_:IngameStoreBook = null;
         var _loc5_:ArchitectBookMediator = null;
         var _loc6_:BoosterpackStoreMainMediator = null;
         var _loc7_:ImprovementStoreMainMediator = null;
         var _loc2_:Object = param1.getBody() as Object;
         var _loc3_:IngameStoreTabProxy = facade.retrieveProxy(IngameStoreTabProxy.NAME) as IngameStoreTabProxy;
         if(!_loc9_)
         {
            if(!_loc2_.container)
            {
            }
            §§goto(addr512);
         }
         _loc4_ = _loc2_.container as IngameStoreBook;
         _loc5_ = facade.retrieveMediator(ArchitectBookMediator.NAME) as ArchitectBookMediator;
         _loc6_ = facade.retrieveMediator(BoosterpackStoreMainMediator.NAME) as BoosterpackStoreMainMediator;
         _loc7_ = facade.retrieveMediator(ImprovementStoreMainMediator.NAME) as ImprovementStoreMainMediator;
         if(_loc10_)
         {
            facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + ImprovementStoreMainMediator.NAME);
            if(_loc10_)
            {
            }
            §§push(_loc3_.currentIndex);
            if(_loc10_ || Boolean(_loc2_))
            {
               var _loc8_:* = §§pop();
               if(_loc10_ || Boolean(this))
               {
                  §§push(IngameStoreTabProxy.ARCHITECT_TAB_INDEX);
                  if(!(_loc9_ && Boolean(this)))
                  {
                     §§push(_loc8_);
                     if(!_loc9_)
                     {
                        if(§§pop() === §§pop())
                        {
                           addr502:
                           if(!_loc9_)
                           {
                              addr510:
                              §§push(0);
                              if(_loc9_ && Boolean(param1))
                              {
                                 addr464:
                                 §§push(_loc8_);
                                 if(_loc10_ || Boolean(param1))
                                 {
                                 }
                                 if(§§pop() !== §§pop())
                                 {
                                    §§push(3);
                                 }
                              }
                           }
                           §§push(2);
                           if(_loc9_)
                           {
                           }
                           §§goto(addr510);
                        }
                        else
                        {
                           §§push(IngameStoreTabProxy.IMPROVEMENT_TAB_INDEX);
                           if(_loc10_ || Boolean(this))
                           {
                              §§goto(addr464);
                           }
                        }
                        addr500:
                        §§goto(addr464);
                        §§push(_loc8_);
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc10_)
                        {
                           §§goto(addr502);
                        }
                        §§goto(addr510);
                     }
                     else
                     {
                        §§push(IngameStoreTabProxy.BOOSTERPACK_TAB_INDEX);
                        if(_loc10_ || Boolean(_loc2_))
                        {
                           §§goto(addr500);
                        }
                     }
                  }
                  §§goto(addr510);
               }
               §§push(1);
               if(_loc10_ || Boolean(param1))
               {
               }
               §§goto(addr510);
            }
            addr106:
            switch(§§pop())
            {
               case 0:
                  this.handleSideMenu(_loc4_,true);
                  if(!_loc9_)
                  {
                     if(_loc6_)
                     {
                        if(_loc10_)
                        {
                           _loc6_.removeRelevantListener();
                           if(_loc10_)
                           {
                           }
                           addr258:
                           _loc6_.removeRelevantListener();
                           if(_loc10_ || Boolean(param1))
                           {
                              addr267:
                              if(!_loc7_)
                              {
                                 if(_loc10_ || Boolean(_loc2_))
                                 {
                                    _loc7_ = new ImprovementStoreMainMediator(ImprovementStoreMainMediator.NAME,_loc4_);
                                    if(_loc10_)
                                    {
                                       facade.registerMediator(_loc7_);
                                    }
                                 }
                                 addr400:
                                 sendNotification(VirtualTaskNotificationInterest.IMPROVEMENT_SHOP_CLOSED);
                                 if(!(_loc9_ && Boolean(_loc2_)))
                                 {
                                    addr411:
                                 }
                                 break;
                              }
                              _loc7_.init();
                              if(_loc9_ && Boolean(_loc3_))
                              {
                              }
                              break;
                           }
                           _loc7_.removeRelevantListener();
                           if(_loc10_ || Boolean(this))
                           {
                              addr363:
                              if(!_loc6_)
                              {
                                 if(_loc10_)
                                 {
                                    addr367:
                                    _loc6_ = new BoosterpackStoreMainMediator(BoosterpackStoreMainMediator.NAME,_loc4_);
                                    if(!_loc9_)
                                    {
                                       facade.registerMediator(_loc6_);
                                    }
                                 }
                              }
                              _loc6_.init();
                              if(_loc10_)
                              {
                              }
                           }
                           §§goto(addr411);
                        }
                        addr383:
                        sendNotification(VirtualTaskNotificationInterest.BOOSTERPACK_STORE_OPENED);
                        if(!_loc9_)
                        {
                           addr389:
                           sendNotification(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_CLOSED);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              §§goto(addr400);
                           }
                           §§goto(addr411);
                        }
                        break;
                     }
                     if(_loc7_)
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           _loc7_.removeRelevantListener();
                           if(_loc9_ && Boolean(_loc2_))
                           {
                           }
                           addr243:
                           _loc5_.removeRelevantListener();
                           if(_loc10_)
                           {
                              addr254:
                              if(_loc6_)
                              {
                                 if(!_loc9_)
                                 {
                                    §§goto(addr258);
                                 }
                                 addr341:
                                 _loc5_.removeRelevantListener();
                                 if(!_loc9_)
                                 {
                                    addr345:
                                    if(_loc7_)
                                    {
                                       if(_loc10_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr258);
                                       }
                                    }
                                    §§goto(addr363);
                                 }
                                 §§goto(addr389);
                              }
                              §§goto(addr267);
                           }
                           §§goto(addr411);
                        }
                        addr211:
                        sendNotification(VirtualTaskNotificationInterest.IMPROVEMENT_SHOP_CLOSED);
                        if(_loc10_ || Boolean(_loc2_))
                        {
                           addr222:
                           break;
                        }
                        §§goto(addr367);
                     }
                     if(!_loc5_)
                     {
                        if(!(_loc9_ && Boolean(_loc3_)))
                        {
                           _loc5_ = new ArchitectBookMediator(ArchitectBookMediator.NAME,_loc4_);
                           if(_loc10_ || Boolean(param1))
                           {
                              facade.registerMediator(_loc5_);
                           }
                        }
                        §§goto(addr222);
                     }
                     if(!_loc2_.itemConfigId)
                     {
                        if(_loc10_)
                        {
                           _loc2_.itemConfigId = -1;
                           if(_loc9_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr383);
                        }
                        §§goto(addr222);
                     }
                     _loc5_.init(_loc2_.cat,_loc2_.itemConfigId);
                     if(!(_loc9_ && Boolean(_loc2_)))
                     {
                        sendNotification(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_OPENED);
                        if(_loc10_)
                        {
                           sendNotification(VirtualTaskNotificationInterest.BOOSTERPACK_STORE_CLOSED);
                           if(_loc10_ || Boolean(param1))
                           {
                              §§goto(addr211);
                           }
                           §§goto(addr222);
                        }
                        §§goto(addr383);
                     }
                     else
                     {
                        §§goto(addr243);
                     }
                  }
                  sendNotification(VirtualTaskNotificationInterest.IMPROVEMENT_SHOP_OPENED);
                  if(_loc10_ || Boolean(param1))
                  {
                     sendNotification(VirtualTaskNotificationInterest.BOOSTERPACK_STORE_CLOSED);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        sendNotification(VirtualTaskNotificationInterest.ARCHITECTUAL_BOOK_CLOSED);
                        if(_loc9_ && Boolean(param1))
                        {
                           §§goto(addr341);
                        }
                     }
                     §§goto(addr267);
                  }
                  §§goto(addr345);
               case 1:
                  this.handleSideMenu(_loc4_);
                  if(!(_loc9_ && Boolean(param1)))
                  {
                     if(_loc5_)
                     {
                        if(_loc10_ || Boolean(param1))
                        {
                           §§goto(addr243);
                        }
                        §§goto(addr258);
                     }
                     §§goto(addr254);
                  }
                  §§goto(addr258);
               case 2:
                  this.handleSideMenu(_loc4_);
                  if(!_loc9_)
                  {
                     if(_loc5_)
                     {
                        if(_loc10_)
                        {
                           §§goto(addr341);
                        }
                        §§goto(addr363);
                     }
                     §§goto(addr345);
                  }
                  §§goto(addr411);
            }
            addr512:
            return;
            addr106:
         }
         facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + BoosterpackStoreMainMediator.NAME);
         if(!_loc9_)
         {
            facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + ImprovementStoreMainMediator.NAME);
            if(_loc9_)
            {
            }
            §§goto(addr106);
         }
         if(_loc4_)
         {
            §§goto(addr106);
         }
         §§goto(addr512);
      }
      
      private function handleSideMenu(param1:IngameStoreBook, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.sideMenuComponent);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(param1.sideMenuComponent);
                     if(_loc3_)
                     {
                     }
                     addr64:
                     §§pop().includeInLayout = param2;
                     addr63:
                  }
               }
            }
            §§push(param2);
            if(_loc3_)
            {
               §§pop().visible = §§pop();
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr63);
                  §§push(param1.sideMenuComponent);
               }
            }
            §§goto(addr64);
         }
      }
   }
}

