package net.bigpoint.cityrama.view.quest.ui.components
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.supportClasses.ItemRenderer;
   
   public class QuestSideItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static const SHOW_QUEST_INFOLAYER:String = "SHOW_QUEST_INFOLAYER";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         SHOW_QUEST_INFOLAYER = "SHOW_QUEST_INFOLAYER";
         if(_loc2_)
         {
         }
         §§goto(addr37);
      }
      
      public static const HIDE_QUEST_INFOLAYER:String = "HIDE_QUEST_INFOLAYER";
      
      if(_loc1_ || _loc2_)
      {
         §§goto(addr37);
      }
      addr37:
      
      public static const QUEST_SIDE_ITEM_CLICKED:String = "QUEST_SIDE_ITEM_CLICKED";
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _2131590956itemGroup:Group;
      
      private var _1364427554newQuest:BriskImageDynaLib;
      
      private var _1340618197prefixIcon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:QuestDetailViewVo;
      
      private var _dataDirty:Boolean;
      
      private var _intervalID:uint;
      
      private var _tween:TweenMax;
      
      private const PREFIX_PRODUCTION_OFFSET:Point;
      
      private const PREFIX_SELLING_OFFSET:Point;
      
      public function QuestSideItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.PREFIX_PRODUCTION_OFFSET = new Point(24,-2.5);
            if(_loc1_ || Boolean(this))
            {
               this.PREFIX_SELLING_OFFSET = new Point(30,0);
               if(_loc1_ || _loc2_)
               {
                  super();
                  if(!(_loc2_ && _loc2_))
                  {
                     mx_internal::_document = this;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this.autoDrawBackground = false;
                        if(!_loc2_)
                        {
                           this.minWidth = 70;
                           if(!(_loc2_ && _loc1_))
                           {
                              this.minHeight = 60;
                              if(_loc2_ && _loc2_)
                              {
                              }
                           }
                           addr113:
                           this.currentState = "normal";
                           if(!_loc2_)
                           {
                              this.addEventListener("click",this.___QuestSideItemRenderer_ItemRenderer1_click);
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr125:
                        this.addEventListener("rollOver",this.___QuestSideItemRenderer_ItemRenderer1_rollOver);
                        if(_loc2_)
                        {
                        }
                     }
                     this.addEventListener("rollOut",this.___QuestSideItemRenderer_ItemRenderer1_rollOut);
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr182);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[]
            }),new State({
               "name":"down",
               "overrides":[]
            })];
            addr182:
            return;
         }
         this.mxmlContent = [this._QuestSideItemRenderer_Group1_i()];
         if(_loc1_ || _loc1_)
         {
            §§goto(addr113);
         }
         §§goto(addr125);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.commitProperties();
            if(_loc3_)
            {
               §§push(this._dataDirty);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr51:
                     §§push(this.prefixIcon);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§push(false);
                        if(_loc3_)
                        {
                           §§pop().visible = §§pop();
                           if(_loc3_)
                           {
                              §§push(this.prefixIcon);
                              if(!_loc2_)
                              {
                                 §§push(false);
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                                 addr376:
                                 §§pop().visible = §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(this.prefixIcon);
                                    if(_loc3_ || _loc2_)
                                    {
                                       addr389:
                                       §§pop().includeInLayout = true;
                                       addr388:
                                       if(_loc3_)
                                       {
                                          addr392:
                                          §§push(this.icon);
                                          if(_loc3_)
                                          {
                                             §§push("gui_popups_smallGoodIcons");
                                             if(!(_loc2_ && Boolean(this)))
                                             {
                                                addr404:
                                                §§pop().dynaLibName = §§pop();
                                                if(_loc2_ && _loc3_)
                                                {
                                                }
                                                addr598:
                                                §§push(this._data);
                                                if(!_loc2_)
                                                {
                                                   addr618:
                                                   §§push(§§pop().isNewQuest);
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      addr617:
                                                      §§push(!§§pop());
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr634:
                                                      §§push(this._data);
                                                   }
                                                }
                                                §§pop().changed = false;
                                             }
                                             addr494:
                                             §§pop().dynaBmpSourceName = §§pop() + this._data.questGfxId;
                                             addr490:
                                             if(!_loc2_)
                                             {
                                                addr497:
                                                §§push(this._data);
                                                if(_loc3_)
                                                {
                                                   §§push(§§pop().isQuestComplete);
                                                   if(_loc3_)
                                                   {
                                                      addr504:
                                                      §§push(§§pop());
                                                      if(!(_loc2_ && _loc3_))
                                                      {
                                                         §§push(§§pop());
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            addr520:
                                                            if(!§§pop())
                                                            {
                                                               if(_loc3_)
                                                               {
                                                                  §§pop();
                                                                  if(_loc3_ || Boolean(this))
                                                                  {
                                                                     addr531:
                                                                     §§push(this._data);
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(§§pop().isNewQuest);
                                                                        if(_loc3_ || _loc3_)
                                                                        {
                                                                        }
                                                                        §§goto(addr618);
                                                                     }
                                                                  }
                                                                  addr576:
                                                               }
                                                               addr588:
                                                               §§push(§§pop());
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               §§goto(addr618);
                                                            }
                                                            addr551:
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               §§goto(addr598);
                                                            }
                                                            else
                                                            {
                                                               this.killTween();
                                                               if(_loc2_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr634);
                                                         }
                                                         addr592:
                                                         if(§§pop())
                                                         {
                                                            if(_loc3_)
                                                            {
                                                               §§pop();
                                                               if(!_loc2_)
                                                               {
                                                                  §§goto(addr598);
                                                               }
                                                            }
                                                            §§goto(addr617);
                                                         }
                                                         §§goto(addr618);
                                                      }
                                                      addr543:
                                                      §§push(§§pop());
                                                      if(!(_loc2_ && _loc3_))
                                                      {
                                                         §§goto(addr551);
                                                      }
                                                      §§goto(addr618);
                                                   }
                                                   §§goto(addr592);
                                                   §§push(§§pop());
                                                }
                                                §§goto(addr618);
                                             }
                                          }
                                          addr487:
                                          §§push("quest");
                                          if(_loc3_)
                                          {
                                             §§goto(addr490);
                                          }
                                          §§goto(addr494);
                                       }
                                       §§push(this._data);
                                       if(!_loc2_)
                                       {
                                          §§push(§§pop().changed);
                                          if(!_loc2_)
                                          {
                                             §§goto(addr588);
                                          }
                                          §§goto(addr617);
                                       }
                                       §§goto(addr598);
                                    }
                                 }
                                 addr621:
                                 this.addEventListener(FlexEvent.UPDATE_COMPLETE,this.showUpdateInfoLayer);
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§goto(addr634);
                                 }
                              }
                              addr449:
                              §§push("quest");
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(§§pop() + this._data.questGfxId);
                              }
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc3_)
                              {
                                 addr464:
                                 §§goto(addr497);
                              }
                              §§goto(addr621);
                           }
                           §§push(this.icon);
                           if(_loc3_)
                           {
                              addr416:
                              §§push("small_");
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(this._data);
                                 if(_loc3_)
                                 {
                                    §§push(§§pop().targetGoodGfxId);
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(_loc3_ || _loc1_)
                                       {
                                          §§pop().dynaBmpSourceName = §§pop();
                                          if(_loc3_)
                                          {
                                             §§goto(addr449);
                                             §§push(this.prefixIcon);
                                          }
                                          §§goto(addr576);
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              addr474:
                              §§push("gui_ui_questSide");
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§pop().dynaLibName = §§pop();
                                 if(!_loc2_)
                                 {
                                    addr485:
                                    §§goto(addr487);
                                    §§push(this.icon);
                                 }
                                 §§goto(addr576);
                              }
                           }
                           §§goto(addr494);
                        }
                        §§pop().includeInLayout = §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           var _loc1_:*;
                           this.newQuest.visible = _loc1_ = this._data.isNewQuest;
                           this.newQuest.includeInLayout = _loc1_;
                           addr359:
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(this._data);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(§§pop().isQuestComplete);
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr543);
                              }
                              addr166:
                              §§push(§§pop().questGfxId);
                              if(_loc3_)
                              {
                                 §§push(QuestGUIProxy.GFXID_PRODUCTION_TASK);
                                 if(_loc3_ || _loc3_)
                                 {
                                    §§push(§§pop() == §§pop());
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(§§pop());
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          if(!§§pop())
                                          {
                                             if(!_loc2_)
                                             {
                                                §§pop();
                                                if(!(_loc2_ && _loc2_))
                                                {
                                                   addr205:
                                                   §§push(this._data);
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§push(§§pop().questGfxId);
                                                      if(!(_loc2_ && Boolean(this)))
                                                      {
                                                         §§push(QuestGUIProxy.GFXID_SELLING_TASK);
                                                         if(_loc3_)
                                                         {
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc3_ || _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr543);
                                                         }
                                                         addr326:
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(_loc3_ || _loc1_)
                                                            {
                                                               §§push(this.prefixIcon);
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                               }
                                                               §§goto(addr388);
                                                            }
                                                            §§goto(addr392);
                                                         }
                                                      }
                                                      addr264:
                                                      §§push(QuestGUIProxy.GFXID_PRODUCTION_TASK);
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      §§goto(addr326);
                                                   }
                                                   §§goto(addr598);
                                                }
                                                §§goto(addr464);
                                             }
                                             §§goto(addr617);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc3_)
                                             {
                                                §§push(this.icon);
                                                if(_loc3_)
                                                {
                                                   §§push("");
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§pop().dynaBmpSourceName = §§pop();
                                                      addr349:
                                                      if(!_loc2_)
                                                      {
                                                         addr252:
                                                         §§push(this._data);
                                                         if(_loc3_ || Boolean(this))
                                                         {
                                                            §§push(§§pop().questGfxId);
                                                            if(!_loc2_)
                                                            {
                                                               §§goto(addr264);
                                                            }
                                                         }
                                                         addr323:
                                                         §§push(§§pop().questGfxId);
                                                      }
                                                      §§push(this.prefixIcon);
                                                      if(_loc3_)
                                                      {
                                                         §§pop().top = this.PREFIX_SELLING_OFFSET.y;
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         §§goto(addr485);
                                                      }
                                                      addr368:
                                                      §§push(true);
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§goto(addr376);
                                                      }
                                                      §§goto(addr389);
                                                   }
                                                   §§goto(addr494);
                                                }
                                                §§goto(addr416);
                                             }
                                          }
                                          else
                                          {
                                             §§push(this.icon);
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                §§goto(addr474);
                                             }
                                          }
                                          §§goto(addr392);
                                       }
                                       §§goto(addr520);
                                    }
                                    §§goto(addr504);
                                 }
                                 if(§§pop() == §§pop())
                                 {
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       §§push(this.prefixIcon);
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§pop().left = this.PREFIX_PRODUCTION_OFFSET.x;
                                          if(!_loc2_)
                                          {
                                             §§push(this.prefixIcon);
                                             if(_loc2_)
                                             {
                                             }
                                             §§goto(addr368);
                                          }
                                          §§goto(addr531);
                                       }
                                       §§pop().top = this.PREFIX_PRODUCTION_OFFSET.y;
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                       §§goto(addr464);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._data);
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§goto(addr323);
                                    }
                                 }
                                 §§goto(addr618);
                              }
                              §§goto(addr326);
                              §§push(QuestGUIProxy.GFXID_SELLING_TASK);
                           }
                           §§push(this.prefixIcon);
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr368);
                           }
                           §§goto(addr449);
                        }
                        §§goto(addr359);
                     }
                     §§pop().left = this.PREFIX_SELLING_OFFSET.x;
                     if(_loc3_)
                     {
                        §§goto(addr349);
                     }
                     §§goto(addr392);
                  }
                  return;
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§push(this.icon);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push("gui_ui_questSide");
                        if(_loc3_)
                        {
                           §§pop().dynaLibName = §§pop();
                           if(_loc3_)
                           {
                              addr141:
                              §§push(this.icon);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push("quest51006");
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(!_loc2_)
                                    {
                                       §§goto(addr497);
                                    }
                                    §§goto(addr376);
                                 }
                              }
                              §§goto(addr474);
                           }
                           else
                           {
                              §§goto(addr205);
                           }
                        }
                        §§goto(addr404);
                     }
                     §§goto(addr392);
                  }
                  §§goto(addr252);
               }
               else
               {
                  §§push(this._data);
                  if(_loc3_)
                  {
                     §§goto(addr166);
                  }
               }
               §§goto(addr404);
            }
            this._tween = TweenMax.to(this.itemGroup,0.5,{
               "horizontalCenter":5,
               "repeat":int.MAX_VALUE,
               "yoyo":true
            });
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr576);
            }
            §§goto(addr404);
         }
         this._dataDirty = false;
         if(_loc3_)
         {
            this.killTween();
            if(_loc3_ || _loc2_)
            {
               §§goto(addr51);
            }
            §§goto(addr392);
         }
         §§goto(addr141);
      }
      
      private function showUpdateInfoLayer(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.showUpdateInfoLayer);
            if(!_loc3_)
            {
               dispatchEvent(new Event(SHOW_QUEST_INFOLAYER,true,true));
               if(_loc3_ && _loc3_)
               {
               }
            }
            this._intervalID = setTimeout(owner.dispatchEvent,1000,new Event(HIDE_QUEST_INFOLAYER,true,true));
         }
      }
      
      private function handleMouseOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            dispatchEvent(new Event(HIDE_QUEST_INFOLAYER,true,true));
         }
      }
      
      private function handleMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            clearTimeout(this._intervalID);
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         dispatchEvent(new Event(SHOW_QUEST_INFOLAYER,true,true));
         addr28:
      }
      
      private function handleClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new Event(QUEST_SIDE_ITEM_CLICKED,true,true));
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.data = param1;
            if(!_loc2_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._dataDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr67);
               }
            }
            this._data = param1 as QuestDetailViewVo;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr67);
         }
         invalidateProperties();
         addr67:
      }
      
      private function killTween() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._tween);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
            §§goto(addr49);
         }
         addr49:
         §§pop().kill();
         if(!(_loc1_ && _loc2_))
         {
            this._tween = null;
            if(_loc2_)
            {
               this.itemGroup.horizontalCenter = 0;
            }
         }
         addr66:
         this._tween;
      }
      
      override public function get measuredHeight() : Number
      {
         return this.minHeight;
      }
      
      private function _QuestSideItemRenderer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.width = 70;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.height = 60;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.mxmlContent = [this._QuestSideItemRenderer_BriskImageDynaLib1_c(),this._QuestSideItemRenderer_BriskImageDynaLib2_i(),this._QuestSideItemRenderer_BriskImageDynaLib3_i(),this._QuestSideItemRenderer_BriskImageDynaLib4_i()];
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr112);
               }
            }
            _loc1_.id = "itemGroup";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr107:
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr112);
            }
            §§goto(addr117);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr107);
            }
            §§goto(addr117);
         }
         addr112:
         this.itemGroup = _loc1_;
         if(!_loc2_)
         {
            addr117:
            BindingManager.executeBindings(this,"itemGroup",this.itemGroup);
         }
         return _loc1_;
      }
      
      private function _QuestSideItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "questmarker_base";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr81);
            }
            addr78:
            _loc1_.document = this;
            §§goto(addr81);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _QuestSideItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.smoothing = true;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.id = "icon";
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr67);
                  }
               }
               §§goto(addr100);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
         this.icon = _loc1_;
         if(_loc3_ || _loc2_)
         {
            BindingManager.executeBindings(this,"icon",this.icon);
         }
         addr100:
         return _loc1_;
      }
      
      private function _QuestSideItemRenderer_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.smoothing = true;
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.id = "prefixIcon";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr95);
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"prefixIcon",this.prefixIcon);
               }
               §§goto(addr95);
            }
         }
         this.prefixIcon = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _QuestSideItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.smoothing = true;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "symbol_new_small";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_ui_questSide";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr123:
                  this.newQuest = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr134);
               }
               addr128:
               BindingManager.executeBindings(this,"newQuest",this.newQuest);
               §§goto(addr134);
            }
            _loc1_.right = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.top = 0;
               if(!_loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.visible = false;
                     if(!_loc3_)
                     {
                        _loc1_.id = "newQuest";
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                     addr134:
                     return _loc1_;
                  }
               }
            }
            §§goto(addr123);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr123);
            }
            §§goto(addr128);
         }
         §§goto(addr123);
      }
      
      public function ___QuestSideItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleClick(param1);
         }
      }
      
      public function ___QuestSideItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this.handleMouseOver(param1);
         }
      }
      
      public function ___QuestSideItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleMouseOut(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3226745icon;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._3226745icon = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get itemGroup() : Group
      {
         return this._2131590956itemGroup;
      }
      
      public function set itemGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2131590956itemGroup;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._2131590956itemGroup = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemGroup",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get newQuest() : BriskImageDynaLib
      {
         return this._1364427554newQuest;
      }
      
      public function set newQuest(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1364427554newQuest;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1364427554newQuest = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"newQuest",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get prefixIcon() : BriskImageDynaLib
      {
         return this._1340618197prefixIcon;
      }
      
      public function set prefixIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1340618197prefixIcon;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1340618197prefixIcon = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"prefixIcon",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

