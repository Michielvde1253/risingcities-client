package net.bigpoint.cityrama.controller.preloaderStartup
{
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.EventStreamProxy;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.UserLevelProxy;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.ExpansionSaleEventProxy;
   import net.bigpoint.cityrama.model.field.PlayFieldHighlightedObjectsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldExpansionsProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.globalbalance.GlobalBalanceProxy;
   import net.bigpoint.cityrama.model.inventory.InventoryProxy;
   import net.bigpoint.cityrama.model.menu.HUDProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsMenuProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.preloader.ApplicationSettingsProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadDynamicServiceProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.server.ServerCommunicationProxy;
   import net.bigpoint.cityrama.model.server.ServerConfigProxy;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PreloaderModelPrepCommand extends SimpleCommand
   {
      public function PreloaderModelPrepCommand()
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
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            facade.registerProxy(new FlashVarsProxy(FlashVarsProxy.NAME));
            if(_loc3_)
            {
               facade.registerProxy(new EventStreamProxy(EventStreamProxy.NAME));
               if(!_loc2_)
               {
                  facade.registerProxy(new ApplicationSettingsProxy(ApplicationSettingsProxy.NAME));
                  if(!_loc2_)
                  {
                     facade.registerProxy(new FilePreloadServiceProxy(FilePreloadServiceProxy.NAME));
                     if(_loc3_)
                     {
                        facade.registerProxy(new FileRuntimeLoadServiceProxy(FileRuntimeLoadServiceProxy.NAME));
                        if(_loc3_)
                        {
                           facade.registerProxy(new FileRuntimeLoadDynamicServiceProxy(FileRuntimeLoadDynamicServiceProxy.NAME));
                           if(!_loc2_)
                           {
                              facade.registerProxy(new ServerStorageProxy(ServerStorageProxy.NAME));
                              if(!_loc2_)
                              {
                                 facade.registerProxy(new TimerProxy(TimerProxy.NAME));
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    facade.registerProxy(new ServerConfigProxy(ServerConfigProxy.NAME));
                                    if(_loc2_ && _loc3_)
                                    {
                                    }
                                 }
                                 §§goto(addr246);
                              }
                              addr217:
                              facade.registerProxy(new PlayfieldProxy(PlayfieldProxy.NAME));
                              if(_loc3_)
                              {
                                 addr225:
                                 facade.registerProxy(new PlayfieldExpansionsProxy(PlayfieldExpansionsProxy.NAME));
                                 if(_loc3_ || _loc2_)
                                 {
                                    addr238:
                                    facade.registerProxy(new ExpansionSaleEventProxy(ExpansionSaleEventProxy.NAME));
                                    if(_loc3_)
                                    {
                                       §§goto(addr246);
                                    }
                                 }
                                 §§goto(addr261);
                              }
                           }
                        }
                        addr169:
                        facade.registerProxy(new CityProxy(CityProxy.NAME));
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           addr182:
                           facade.registerProxy(new PlayerGoodsStockProxy(PlayerGoodsStockProxy.NAME));
                           if(!_loc2_)
                           {
                              facade.registerProxy(new InventoryProxy());
                              if(_loc3_)
                              {
                                 addr196:
                                 facade.registerProxy(new GlobalBalanceProxy(GlobalBalanceProxy.NAME));
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                              }
                              addr246:
                              facade.registerProxy(new UserLevelProxy(UserLevelProxy.NAME));
                              if(_loc3_)
                              {
                                 addr261:
                                 facade.registerProxy(new PlayFieldHighlightedObjectsProxy(PlayFieldHighlightedObjectsProxy.NAME));
                                 if(_loc3_)
                                 {
                                 }
                              }
                              §§goto(addr277);
                           }
                           §§goto(addr225);
                        }
                        §§goto(addr238);
                     }
                  }
                  facade.registerProxy(new ServerCommunicationProxy(ServerCommunicationProxy.NAME));
                  if(_loc3_)
                  {
                     facade.registerProxy(new PlayerProxy(PlayerProxy.NAME));
                     if(_loc3_)
                     {
                        facade.registerProxy(new LocalStorageProxy(LocalStorageProxy.NAME));
                        if(!_loc2_)
                        {
                           facade.registerProxy(new OptionsMenuProxy());
                           if(_loc3_)
                           {
                              facade.registerProxy(new QuestProxy(QuestProxy.NAME));
                              if(_loc3_ || _loc2_)
                              {
                              }
                              §§goto(addr196);
                           }
                        }
                     }
                     §§goto(addr182);
                  }
                  addr277:
                  facade.registerProxy(new FeatureProxy(FeatureProxy.NAME));
                  return;
               }
               facade.registerProxy(new EventProxy(EventProxy.NAME));
               if(!_loc2_)
               {
                  facade.registerProxy(new GameConfigProxy(GameConfigProxy.NAME));
                  if(_loc3_)
                  {
                     §§goto(addr169);
                  }
                  §§goto(addr246);
               }
            }
            facade.registerProxy(new HUDProxy(HUDProxy.NAME));
            if(_loc2_)
            {
            }
            §§goto(addr246);
         }
         facade.registerProxy(new PlayerResourceProxy(PlayerResourceProxy.NAME));
         if(!_loc2_)
         {
            §§goto(addr217);
         }
         §§goto(addr246);
      }
   }
}

