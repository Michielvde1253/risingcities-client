package net.bigpoint.cityrama.controller.options
{
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UIOptionsSettingsCommand extends SimpleCommand implements ICommand
   {
      public function UIOptionsSettingsCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = true;
         var _loc2_:ServerStorageProxy = facade.retrieveProxy(ServerStorageProxy.NAME) as ServerStorageProxy;
         §§push(_loc2_.uiDataDTO.lowTraffic);
         if(!_loc11_)
         {
            §§push(!§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(_loc2_.uiDataDTO.lowGraphicsQuality);
         if(!(_loc11_ && _loc3_))
         {
            §§push(!§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(_loc2_.uiDataDTO.increasingTips);
         if(_loc12_)
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         §§push(_loc2_.uiDataDTO.increasingSimbols);
         if(!_loc11_)
         {
            §§push(§§pop());
         }
         var _loc6_:* = §§pop();
         §§push(_loc2_.uiDataDTO.soundActive);
         if(_loc12_)
         {
            §§push(§§pop());
         }
         var _loc7_:* = §§pop();
         §§push(_loc2_.uiDataDTO.rcVerification);
         if(!(_loc11_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc8_:* = §§pop();
         §§push(_loc2_.uiDataDTO.fasterNotification);
         if(_loc12_)
         {
            §§push(§§pop());
         }
         var _loc9_:* = §§pop();
         §§push(_loc2_.uiDataDTO.fullscreenActive);
         if(!_loc11_)
         {
            §§push(§§pop());
         }
         var _loc10_:* = §§pop();
         if(_loc12_)
         {
            §§push(OptionsGlobalVariables.getInstance());
            if(!_loc11_)
            {
               §§push(_loc5_);
               if(_loc12_)
               {
                  §§pop().showFloater = §§pop();
                  if(_loc12_ || Boolean(param1))
                  {
                     §§push(OptionsGlobalVariables.getInstance());
                     if(!_loc11_)
                     {
                        §§push(_loc6_);
                        if(_loc12_)
                        {
                           §§pop().showDropIcons = §§pop();
                           if(!_loc11_)
                           {
                              §§push(OptionsGlobalVariables.getInstance());
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 §§push(_loc3_);
                                 if(!_loc11_)
                                 {
                                    §§pop().normalCitizenAmount = §§pop();
                                    if(_loc12_ || Boolean(param1))
                                    {
                                    }
                                    addr212:
                                    §§push(OptionsGlobalVariables.getInstance());
                                    if(!(_loc11_ && _loc3_))
                                    {
                                       addr222:
                                       §§pop().soundActive = _loc7_;
                                       if(!(_loc11_ && _loc3_))
                                       {
                                          addr230:
                                          §§push(OptionsGlobalVariables.getInstance());
                                          if(_loc11_)
                                          {
                                          }
                                          addr263:
                                          §§pop().viewedQuests = _loc2_.uiDataDTO.viewedQuest;
                                          addr261:
                                       }
                                    }
                                 }
                                 addr174:
                                 §§pop().showRCVerification = §§pop();
                                 if(_loc12_ || Boolean(this))
                                 {
                                    §§push(OptionsGlobalVariables.getInstance());
                                    if(_loc12_)
                                    {
                                       §§push(_loc9_);
                                       if(_loc12_)
                                       {
                                       }
                                       §§goto(addr222);
                                    }
                                 }
                              }
                              §§push(_loc2_.uiDataDTO);
                              if(!(_loc11_ && Boolean(this)))
                              {
                                 §§pop().viewedPlayfieldItemConfigIds = §§pop().viewedPlayfieldItemConfigIds;
                                 if(_loc12_ || Boolean(param1))
                                 {
                                    §§goto(addr261);
                                    §§push(OptionsGlobalVariables.getInstance());
                                 }
                              }
                              §§goto(addr263);
                           }
                           addr192:
                           §§push(OptionsGlobalVariables.getInstance());
                           if(!(_loc11_ && _loc3_))
                           {
                              addr201:
                              §§push(_loc10_);
                              if(!_loc11_)
                              {
                                 addr204:
                                 §§pop().fullscreenActive = §§pop();
                                 if(!(_loc11_ && Boolean(this)))
                                 {
                                    §§goto(addr212);
                                 }
                                 §§goto(addr230);
                              }
                              §§goto(addr222);
                           }
                           §§goto(addr230);
                        }
                     }
                  }
                  return;
               }
               addr189:
               §§pop().fasterNotification = §§pop();
               if(_loc12_)
               {
                  §§goto(addr192);
               }
               §§goto(addr230);
            }
            addr171:
            §§push(_loc8_);
            if(!_loc11_)
            {
               §§goto(addr174);
            }
            §§goto(addr204);
         }
         §§push(OptionsGlobalVariables.getInstance());
         if(!(_loc11_ && Boolean(_loc2_)))
         {
            §§push(_loc4_);
            if(_loc12_ || _loc3_)
            {
               §§pop().highQuality = §§pop();
               if(_loc12_ || Boolean(param1))
               {
                  §§push(OptionsGlobalVariables.getInstance());
                  if(_loc11_)
                  {
                  }
                  §§goto(addr201);
               }
               §§goto(addr212);
            }
            §§goto(addr189);
         }
         §§goto(addr171);
      }
   }
}

