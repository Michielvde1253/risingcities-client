package net.bigpoint.cityrama.controller.field
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import net.bigpoint.cityrama.model.quest.QuestProxy;
   import net.bigpoint.cityrama.model.quest.QuestTabProxy;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PlayfieldSwitchFieldObject;
   import net.bigpoint.cityrama.view.miniLayer.SwitchPlayfieldQueryMiniLayerMediator;
   import net.bigpoint.cityrama.view.miniLayer.ui.QueryMiniLayer;
   import net.bigpoint.cityrama.view.quest.ui.QuestTabbedBookMediator;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestTabbedPopup;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayfieldSwitchFieldObjectClickedCommand extends SimpleCommand
   {
      public function PlayfieldSwitchFieldObjectClickedCommand()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:PopupSettingsVo = null;
         var _loc5_:QuestProxy = null;
         var _loc6_:* = 0;
         var _loc7_:QuestGUIProxy = null;
         var _loc8_:Object = null;
         var _loc2_:PlayfieldSwitchFieldObject = param1.getBody() as PlayfieldSwitchFieldObject;
         if(!(_loc9_ && Boolean(this)))
         {
            §§push(_loc2_ == null);
            if(_loc10_)
            {
               if(!§§pop())
               {
                  if(_loc10_ || Boolean(this))
                  {
                  }
               }
               addr68:
               if(§§pop())
               {
                  if(_loc10_ || Boolean(this))
                  {
                     return;
                  }
               }
               addr77:
               var _loc4_:FeatureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
               if(!_loc9_)
               {
                  §§push(_loc2_.playfieldSwitchFieldObjectVo);
                  if(_loc10_)
                  {
                     §§push(§§pop().enabledFeatureType);
                     if(!_loc9_)
                     {
                        addr256:
                        §§push("");
                        if(_loc10_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc10_)
                           {
                              §§push(§§pop());
                              if(!_loc9_)
                              {
                                 if(!§§pop())
                                 {
                                    addr154:
                                    if(_loc10_ || Boolean(_loc2_))
                                    {
                                       §§pop();
                                       if(_loc10_ || Boolean(_loc3_))
                                       {
                                          §§push(_loc2_.playfieldSwitchFieldObjectVo);
                                          if(_loc10_)
                                          {
                                          }
                                          addr254:
                                          §§push(§§pop().questIdentifier);
                                          §§push("");
                                       }
                                    }
                                    §§pop();
                                    if(_loc10_ || Boolean(param1))
                                    {
                                    }
                                    addr185:
                                    _loc3_ = new PopupSettingsVo(PopupSettingsVo.MINI_POPUP);
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       _loc3_.modal = true;
                                       if(_loc10_ || Boolean(_loc3_))
                                       {
                                          _loc3_.viewClass = QueryMiniLayer;
                                          if(_loc9_ && Boolean(param1))
                                          {
                                          }
                                          addr223:
                                          _loc3_.mediatorName = SwitchPlayfieldQueryMiniLayerMediator.NAME;
                                          if(!(_loc9_ && Boolean(param1)))
                                          {
                                             addr234:
                                             _loc3_.data = _loc2_.playfieldSwitchFieldObjectVo.targetPlayfieldId;
                                             if(_loc10_ || Boolean(_loc3_))
                                             {
                                                facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
                                             }
                                          }
                                       }
                                       §§goto(addr366);
                                    }
                                    _loc3_.mediatorClass = SwitchPlayfieldQueryMiniLayerMediator;
                                    if(!_loc9_)
                                    {
                                       §§goto(addr223);
                                    }
                                    §§goto(addr234);
                                 }
                                 §§goto(addr182);
                              }
                              addr146:
                              if(§§pop())
                              {
                                 if(_loc10_ || Boolean(param1))
                                 {
                                    §§goto(addr154);
                                 }
                              }
                              §§goto(addr182);
                           }
                           addr181:
                           addr182:
                           if(§§pop())
                           {
                              if(!_loc9_)
                              {
                                 §§goto(addr185);
                              }
                              else
                              {
                                 addr257:
                                 _loc5_ = facade.retrieveProxy(QuestProxy.NAME) as QuestProxy;
                                 §§push(uint(_loc5_.getActiveQuestIdByLocaleIdentifier(_loc2_.playfieldSwitchFieldObjectVo.questIdentifier)));
                                 if(!_loc9_)
                                 {
                                    _loc6_ = §§pop();
                                    §§push(_loc6_);
                                 }
                                 if(§§pop() != 0)
                                 {
                                    _loc7_ = facade.retrieveProxy(QuestGUIProxy.NAME) as QuestGUIProxy;
                                    _loc8_ = {};
                                    _loc8_.quest = _loc7_.getQuestDetailViewVo(_loc6_);
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       _loc8_.index = QuestTabProxy.QUEST_DETAIL_TAB_INDEX;
                                    }
                                    _loc3_ = new PopupSettingsVo(PopupSettingsVo.PAPER_POPUP);
                                    if(!_loc9_)
                                    {
                                       _loc3_.modal = true;
                                       if(!_loc9_)
                                       {
                                          _loc3_.viewClass = QuestTabbedPopup;
                                          if(_loc10_)
                                          {
                                             _loc3_.mediatorClass = QuestTabbedBookMediator;
                                             if(_loc10_ || Boolean(param1))
                                             {
                                             }
                                             addr345:
                                             _loc3_.data = _loc8_;
                                             if(_loc10_)
                                             {
                                                facade.sendNotification(ApplicationNotificationConstants.POPUP_CREATE,_loc3_);
                                                if(_loc9_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                          }
                                          _loc3_.mediatorName = QuestTabbedBookMediator.NAME;
                                          if(_loc10_)
                                          {
                                             §§goto(addr345);
                                          }
                                       }
                                       facade.sendNotification(ApplicationNotificationConstants.QUEST_LAYER_OPENED);
                                    }
                                 }
                              }
                           }
                           else
                           {
                              §§goto(addr254);
                              §§push(_loc2_.playfieldSwitchFieldObjectVo);
                           }
                           addr366:
                           return;
                           §§push(§§pop());
                        }
                        if(§§pop() != §§pop())
                        {
                           §§goto(addr257);
                        }
                        §§goto(addr366);
                     }
                     addr126:
                     §§push("");
                     if(_loc10_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc10_ || Boolean(_loc2_))
                        {
                           §§push(!§§pop());
                           if(!_loc9_)
                           {
                              §§goto(addr146);
                              §§push(§§pop());
                           }
                           §§goto(addr181);
                        }
                        §§goto(addr154);
                     }
                     §§goto(addr256);
                  }
                  §§push(§§pop().enabledFeatureType);
                  if(_loc10_)
                  {
                     §§goto(addr126);
                  }
                  §§goto(addr254);
               }
               §§push(_loc4_.isFeatureEnabled(_loc2_.playfieldSwitchFieldObjectVo.enabledFeatureType));
               if(_loc10_ || Boolean(_loc2_))
               {
                  §§goto(addr181);
               }
               §§goto(addr182);
            }
            §§pop();
            if(_loc9_ && Boolean(_loc2_))
            {
            }
            §§goto(addr77);
         }
         §§goto(addr68);
         §§push(_loc2_.playfieldSwitchFieldObjectVo == null);
      }
   }
}

