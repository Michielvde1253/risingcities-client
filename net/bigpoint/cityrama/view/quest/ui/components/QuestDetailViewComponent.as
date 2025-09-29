package net.bigpoint.cityrama.view.quest.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.quest.ui.QuestDetailViewMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class QuestDetailViewComponent extends Group implements IBindingClient
   {
      public static const EVENT_COLLECT_REWARD:String = "EVENT_COLLECT_REWARD";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         EVENT_COLLECT_REWARD = "EVENT_COLLECT_REWARD";
      }
      
      private var _1443225712characterGfx:BriskImageDynaLib;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1256457025rewardButton:MultistateButton;
      
      private var _1412873884rewardHeader:LocaLabel;
      
      private var _1690977389rewardList:RewardSlideComponent;
      
      private var _110132044task1:QuestDetailTaskComponent;
      
      private var _110132045task2:QuestDetailTaskComponent;
      
      private var _110132046task3:QuestDetailTaskComponent;
      
      private var _110132047task4:QuestDetailTaskComponent;
      
      private var _640748658taskHeader:QuestHeaderComponent;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:QuestDetailViewVo;
      
      private var _dirty:Boolean;
      
      private var _taskComponentList:Vector.<QuestDetailTaskComponent>;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function QuestDetailViewComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(!(_loc4_ && _loc1_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ && _loc1_)
                  {
                  }
                  addr272:
                  §§pop().§§slot[4] = 0;
                  addr275:
                  loop0:
                  while(true)
                  {
                     §§push(§§newactivation());
                     loop1:
                     while(true)
                     {
                        §§push(§§pop().§§slot[4]);
                        while(true)
                        {
                           §§push(§§newactivation());
                           while(true)
                           {
                              if(§§pop() < §§pop().§§slot[1].length)
                              {
                                 Binding(bindings[i]).execute();
                                 if(!(_loc3_ || _loc2_))
                                 {
                                    continue loop0;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_ && _loc1_)
                                 {
                                    continue loop1;
                                 }
                                 §§push(§§pop().§§slot[4]);
                                 if(_loc4_ && Boolean(this))
                                 {
                                    break;
                                 }
                                 §§push(uint(§§pop() + 1));
                                 if(!_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    continue;
                                 }
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc3_)
                                 {
                                    continue loop0;
                                 }
                              }
                              return;
                           }
                        }
                     }
                  }
               }
               addr115:
               §§push(§§newactivation());
               if(_loc3_ || _loc3_)
               {
                  addr123:
                  §§pop().§§slot[3] = this;
                  if(!(_loc4_ && _loc2_))
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_)
                        {
                           addr138:
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_quest_ui_components_QuestDetailViewComponentWatcherSetupUtil");
                              if(_loc3_)
                              {
                              }
                              addr264:
                              this.addEventListener("creationComplete",this.___QuestDetailViewComponent_Group1_creationComplete);
                              if(!_loc4_)
                              {
                                 addr271:
                                 §§push(§§newactivation());
                              }
                              §§goto(addr275);
                           }
                        }
                        addr208:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc3_)
                        {
                           this.percentWidth = 100;
                           if(_loc4_)
                           {
                           }
                           §§goto(addr264);
                        }
                        this.percentHeight = 100;
                        if(_loc3_)
                        {
                           this.maxWidth = 755;
                           if(_loc3_)
                           {
                              this.horizontalCenter = 0;
                              if(_loc3_ || _loc1_)
                              {
                                 addr250:
                                 this.mxmlContent = [this._QuestDetailViewComponent_VGroup1_c(),this._QuestDetailViewComponent_BriskImageDynaLib3_i()];
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    §§goto(addr264);
                                 }
                              }
                              §§goto(addr275);
                           }
                        }
                        §§goto(addr271);
                     }
                     addr170:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return QuestDetailViewComponent[param1];
                     },bindings,watchers);
                     if(_loc3_ || _loc2_)
                     {
                        addr186:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr208);
                        }
                        §§goto(addr250);
                     }
                     §§goto(addr271);
                  }
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[5]["init"](null);
                     addr151:
                     if(_loc3_)
                     {
                        §§goto(addr170);
                     }
                     §§goto(addr275);
                  }
               }
               §§goto(addr272);
            }
            addr41:
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr115);
                  }
                  §§goto(addr138);
               }
               addr70:
               super();
               if(!(_loc4_ && Boolean(this)))
               {
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[1] = this._QuestDetailViewComponent_bindingsSetup();
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(!_loc4_)
                           {
                              §§pop().§§slot[2] = [];
                              if(_loc3_ || _loc1_)
                              {
                                 §§goto(addr115);
                              }
                              §§goto(addr170);
                           }
                           §§goto(addr123);
                        }
                        §§goto(addr250);
                     }
                     §§goto(addr151);
                  }
                  §§goto(addr186);
               }
               §§goto(addr264);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(!_loc4_)
            {
               §§goto(addr70);
            }
            §§goto(addr115);
         }
         §§goto(addr41);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            QuestDetailViewComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.rewardHeader.text = LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.rewardsHeader.capital");
            if(!_loc1_)
            {
               §§push(this.rewardButton);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(LocaUtils.getString("rcl.questbook.layer","rcl.questbook.layer.collectReward"));
                  if(_loc2_ || _loc2_)
                  {
                     §§pop().label = §§pop();
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
                  addr78:
                  §§pop().toolTip = §§pop();
               }
               addr74:
               §§goto(addr78);
               §§push(LocaUtils.getString("rcl.tooltips","rcl.tooltips.rewardLayer.level.button"));
            }
            §§goto(addr74);
            §§push(this.rewardButton);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:* = 0;
         var _loc2_:QuestDetailTaskComponent = null;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            super.commitProperties();
            if(_loc7_)
            {
               §§push(Boolean(this._data));
               if(_loc7_ || Boolean(_loc1_))
               {
                  if(§§pop())
                  {
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        §§pop();
                        if(!(_loc6_ && Boolean(_loc1_)))
                        {
                           §§push(this._dirty);
                           if(_loc6_ && _loc3_)
                           {
                           }
                        }
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(_loc1_)))
                  {
                     this._dirty = false;
                     if(!(_loc6_ && _loc3_))
                     {
                        if(!this._taskComponentList)
                        {
                           if(_loc7_ || Boolean(this))
                           {
                              this._taskComponentList = new <QuestDetailTaskComponent>[this.task1,this.task2,this.task3,this.task4];
                              if(_loc6_ && _loc3_)
                              {
                              }
                              addr188:
                              this.flavourText.text = this._data.bubbleText;
                              if(!(_loc6_ && Boolean(_loc2_)))
                              {
                                 addr201:
                                 this.taskHeader.data = this._data;
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    addr217:
                                    this.rewardList.data = this._data.rewards;
                                    if(_loc7_ || Boolean(this))
                                    {
                                    }
                                 }
                              }
                           }
                        }
                     }
                     §§push(this.rewardList);
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        §§push(this._data);
                        if(!(_loc6_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop().isQuestComplete);
                           if(_loc7_ || _loc3_)
                           {
                              §§push(!§§pop());
                           }
                           §§pop().showPaging = §§pop();
                           if(_loc7_)
                           {
                              var _loc3_:*;
                              this.rewardButton.visible = _loc3_ = this._data.isQuestComplete;
                              this.rewardButton.includeInLayout = _loc3_;
                              if(_loc7_ || _loc3_)
                              {
                                 §§goto(addr188);
                              }
                              §§goto(addr201);
                           }
                        }
                     }
                     §§goto(addr217);
                  }
                  §§push(this.characterGfx);
                  §§push("quest_giver_");
                  if(!(_loc6_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop() + this._data.questGiverGfxId);
                  }
                  §§pop().dynaBmpSourceName = §§pop();
                  if(_loc6_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr338);
            }
            §§push(0);
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               _loc1_ = §§pop();
            }
            §§goto(addr259);
         }
         addr259:
         for each(_loc2_ in this._taskComponentList)
         {
            if(_loc7_)
            {
               §§push(_loc2_);
               §§push(_loc2_);
               §§push(this._data.tasks[_loc1_] == null);
               if(_loc7_ || Boolean(this))
               {
                  §§push(!§§pop());
               }
               §§pop().includeInLayout = §§pop().visible = §§pop();
               if(_loc7_)
               {
                  if(this._data.tasks[_loc1_] != null)
                  {
                     if(!_loc7_)
                     {
                        continue;
                     }
                     _loc2_.data = this._data.tasks[_loc1_];
                     if(_loc6_)
                     {
                        continue;
                     }
                  }
               }
            }
            §§push(_loc1_);
            if(_loc7_ || Boolean(_loc1_))
            {
               §§push(uint(§§pop() + 1));
            }
            _loc1_ = §§pop();
         }
         addr338:
      }
      
      private function rewardButtonClickHandler() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.rewardButton.enabled = false;
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         dispatchEvent(new Event(EVENT_COLLECT_REWARD,true,true));
         addr28:
      }
      
      public function set data(param1:QuestDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._data = param1;
            if(_loc3_)
            {
               this._dirty = true;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr45);
            }
         }
         invalidateProperties();
         addr45:
      }
      
      private function _QuestDetailViewComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 3;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = -26;
               if(_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.left = -3;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  _loc1_.right = -6;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr83);
         }
         _loc1_.mxmlContent = [this._QuestDetailViewComponent_VGroup2_c(),this._QuestDetailViewComponent_Group4_c()];
         if(_loc3_)
         {
            §§goto(addr83);
         }
         addr83:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr89);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            _loc1_.gap = 4;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._QuestDetailViewComponent_QuestHeaderComponent1_i(),this._QuestDetailViewComponent_Group2_c(),this._QuestDetailViewComponent_HGroup1_c(),this._QuestDetailViewComponent_Group3_c()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               addr86:
               _loc1_.document = this;
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr86);
            }
         }
         addr89:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_QuestHeaderComponent1_i() : QuestHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QuestHeaderComponent = new QuestHeaderComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!_loc3_)
            {
               _loc1_.height = 36;
               if(_loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.id = "taskHeader";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr73);
            }
         }
         BindingManager.executeBindings(this,"taskHeader",this.taskHeader);
         addr73:
         this.taskHeader = _loc1_;
         if(_loc3_ && Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 2;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr39);
            }
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!_loc2_)
            {
               _loc1_.height = 40;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr71);
         }
         _loc1_.mxmlContent = [this._QuestDetailViewComponent_LocaLabel1_i()];
         if(_loc3_)
         {
            addr71:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr81);
               }
            }
            §§goto(addr81);
         }
         addr81:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "flavorText";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.minWidth = 1;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.percentWidth = 70;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr94:
                  BindingManager.executeBindings(this,"flavourText",this.flavourText);
               }
            }
            §§goto(addr100);
         }
         _loc1_.id = "flavourText";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr100);
            }
            this.flavourText = _loc1_;
            if(_loc3_)
            {
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _QuestDetailViewComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 1;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._QuestDetailViewComponent_DebossedBackgroundComponent1_c(),this._QuestDetailViewComponent_HGroup2_c()];
                  if(_loc3_)
                  {
                  }
               }
               addr63:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr63);
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr63:
               _loc1_.document = this;
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr63);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.paddingTop = 3;
                  if(_loc2_)
                  {
                  }
                  addr108:
                  _loc1_.document = this;
               }
            }
            _loc1_.paddingRight = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.paddingLeft = 3;
               if(_loc3_)
               {
                  _loc1_.gap = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._QuestDetailViewComponent_VGroup3_c(),this._QuestDetailViewComponent_Group5_c()];
                     if(_loc2_)
                     {
                     }
                     §§goto(addr108);
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr108);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 5;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.height = 268;
                  if(!_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.maxHeight = 268;
                        if(_loc3_ && _loc3_)
                        {
                        }
                        addr81:
                        _loc1_.top = 0;
                        if(_loc2_ || _loc3_)
                        {
                           addr98:
                           _loc1_.mxmlContent = [this._QuestDetailViewComponent_QuestDetailTaskComponent1_i(),this._QuestDetailViewComponent_QuestDetailTaskComponent2_i(),this._QuestDetailViewComponent_QuestDetailTaskComponent3_i(),this._QuestDetailViewComponent_QuestDetailTaskComponent4_i()];
                           if(_loc2_)
                           {
                           }
                        }
                        addr116:
                        _loc1_.document = this;
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        §§goto(addr116);
                     }
                  }
               }
            }
            §§goto(addr119);
         }
         _loc1_.minHeight = 1;
         if(!_loc3_)
         {
            _loc1_.bottom = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr81);
            }
            addr119:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _QuestDetailViewComponent_QuestDetailTaskComponent1_i() : QuestDetailTaskComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestDetailTaskComponent = new QuestDetailTaskComponent();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.maxHeight = 268;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.id = "task1";
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               addr104:
               BindingManager.executeBindings(this,"task1",this.task1);
            }
            this.task1 = _loc1_;
            if(_loc3_ || _loc2_)
            {
               §§goto(addr104);
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_QuestDetailTaskComponent2_i() : QuestDetailTaskComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestDetailTaskComponent = new QuestDetailTaskComponent();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
                  _loc1_.maxHeight = 268;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr64);
            }
            addr59:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  addr64:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr69:
                     this.task2 = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr80);
                  }
                  BindingManager.executeBindings(this,"task2",this.task2);
                  §§goto(addr80);
               }
               addr80:
               return _loc1_;
            }
            §§goto(addr69);
         }
         _loc1_.id = "task2";
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr59);
         }
         §§goto(addr69);
      }
      
      private function _QuestDetailViewComponent_QuestDetailTaskComponent3_i() : QuestDetailTaskComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestDetailTaskComponent = new QuestDetailTaskComponent();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr89:
               BindingManager.executeBindings(this,"task3",this.task3);
            }
            _loc1_.maxHeight = 268;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.id = "task3";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr89);
                  }
               }
            }
            this.task3 = _loc1_;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr89);
            }
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_QuestDetailTaskComponent4_i() : QuestDetailTaskComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestDetailTaskComponent = new QuestDetailTaskComponent();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.maxHeight = 268;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "task4";
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr95);
                        }
                     }
                  }
               }
               addr89:
               BindingManager.executeBindings(this,"task4",this.task4);
               §§goto(addr95);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr95);
         }
         this.task4 = _loc1_;
         if(_loc3_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._QuestDetailViewComponent_BriskImageDynaLib1_c(),this._QuestDetailViewComponent_VGroup4_c()];
            if(_loc2_)
            {
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         addr60:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ && Boolean(this))
            {
            }
            addr47:
            _loc1_.document = this;
            §§goto(addr50);
         }
         _loc1_.dynaBmpSourceName = "blue_reward_bg";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr50:
            return _loc1_;
         }
         §§goto(addr47);
      }
      
      private function _QuestDetailViewComponent_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.paddingTop = 15;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = "middle";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr75);
               }
            }
            §§goto(addr67);
         }
         _loc1_.mxmlContent = [this._QuestDetailViewComponent_Group6_c(),this._QuestDetailViewComponent_VGroup5_c()];
         if(!_loc3_)
         {
            addr67:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._QuestDetailViewComponent_BlueBarComponent1_c(),this._QuestDetailViewComponent_BriskImageDynaLib2_c(),this._QuestDetailViewComponent_HGroup3_c()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         _loc1_.document = this;
         addr63:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(_loc3_)
            {
            }
            addr69:
            _loc1_.document = this;
            §§goto(addr72);
         }
         _loc1_.height = 38;
         if(_loc3_ || _loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            addr72:
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _QuestDetailViewComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr73);
            }
            _loc1_.top = -10;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.left = 5;
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 90;
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr98);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr90);
         }
         _loc1_.height = 38;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._QuestDetailViewComponent_LocaLabel2_i()];
            if(_loc2_)
            {
               addr90:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     addr95:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr98);
            }
            addr98:
            return _loc1_;
         }
         §§goto(addr95);
      }
      
      private function _QuestDetailViewComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.styleName = "fieldInfoSubHeader2";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 70;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            _loc1_.id = "rewardHeader";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr79:
               this.rewardHeader = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            §§goto(addr79);
         }
         addr84:
         BindingManager.executeBindings(this,"rewardHeader",this.rewardHeader);
         addr90:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr49);
         }
         addr49:
         _loc1_.gap = -6;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._QuestDetailViewComponent_Group7_c(),this._QuestDetailViewComponent_MultistateButton1_i()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._QuestDetailViewComponent_RewardSlideComponent1_i(),this._QuestDetailViewComponent_UiInfolayerAlignmentLine1_i()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_RewardSlideComponent1_i() : RewardSlideComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RewardSlideComponent = new RewardSlideComponent();
         if(_loc2_)
         {
            _loc1_.id = "rewardList";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr58);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr58);
            }
         }
         BindingManager.executeBindings(this,"rewardList",this.rewardList);
         addr58:
         this.rewardList = _loc1_;
         if(_loc2_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _QuestDetailViewComponent_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc2_)
         {
            _loc1_.left = 0;
            if(_loc2_)
            {
               _loc1_.right = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 23;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "uiInfolayerAlignmentLine";
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            addr88:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               addr94:
               return _loc1_;
            }
         }
         this.uiInfolayerAlignmentLine = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr88);
      }
      
      private function _QuestDetailViewComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.styleName = "confirm";
            if(_loc3_ || _loc3_)
            {
               _loc1_.width = 188;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.includeInLayout = false;
                  if(!_loc2_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
               §§goto(addr96);
            }
            _loc1_.addEventListener("click",this.__rewardButton_click);
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "rewardButton";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr101);
                  }
                  addr96:
                  this.rewardButton = _loc1_;
                  if(_loc3_)
                  {
                     addr101:
                     BindingManager.executeBindings(this,"rewardButton",this.rewardButton);
                  }
                  §§goto(addr107);
               }
            }
            §§goto(addr107);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr96);
         }
         addr107:
         return _loc1_;
      }
      
      public function __rewardButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.rewardButtonClickHandler();
         }
      }
      
      private function _QuestDetailViewComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "quest_polaroid_worker";
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(_loc3_ || Boolean(this))
         {
            addr40:
            _loc1_.top = -44;
            if(!_loc2_)
            {
               _loc1_.left = -30;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "characterGfx";
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr72:
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               this.characterGfx = _loc1_;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr105);
            }
            BindingManager.executeBindings(this,"characterGfx",this.characterGfx);
            addr105:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      public function ___QuestDetailViewComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete();
         }
      }
      
      private function _QuestDetailViewComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc3_)
                  {
                     addr95:
                     §§push(0);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                        },null,"uiInfolayerAlignmentLine.alignment");
                        if(_loc3_ || _loc2_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ && _loc1_)
                           {
                           }
                           addr103:
                           §§push(§§pop().§§slot[1]);
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return QuestDetailViewMediator.UI_LINE_ID;
                     },null,"uiInfolayerAlignmentLine.lineId");
                  }
                  §§goto(addr104);
               }
            }
            §§goto(addr103);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr95);
            §§push(1);
         }
         addr104:
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get characterGfx() : BriskImageDynaLib
      {
         return this._1443225712characterGfx;
      }
      
      public function set characterGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1443225712characterGfx;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1443225712characterGfx = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterGfx",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardButton() : MultistateButton
      {
         return this._1256457025rewardButton;
      }
      
      public function set rewardButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1256457025rewardButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardButton",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._1256457025rewardButton = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardHeader() : LocaLabel
      {
         return this._1412873884rewardHeader;
      }
      
      public function set rewardHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1412873884rewardHeader;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1412873884rewardHeader = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardHeader",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : RewardSlideComponent
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:RewardSlideComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1690977389rewardList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1690977389rewardList = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get task1() : QuestDetailTaskComponent
      {
         return this._110132044task1;
      }
      
      public function set task1(param1:QuestDetailTaskComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._110132044task1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._110132044task1 = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"task1",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get task2() : QuestDetailTaskComponent
      {
         return this._110132045task2;
      }
      
      public function set task2(param1:QuestDetailTaskComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110132045task2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"task2",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._110132045task2 = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get task3() : QuestDetailTaskComponent
      {
         return this._110132046task3;
      }
      
      public function set task3(param1:QuestDetailTaskComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110132046task3;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._110132046task3 = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"task3",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get task4() : QuestDetailTaskComponent
      {
         return this._110132047task4;
      }
      
      public function set task4(param1:QuestDetailTaskComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._110132047task4;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._110132047task4 = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"task4",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get taskHeader() : QuestHeaderComponent
      {
         return this._640748658taskHeader;
      }
      
      public function set taskHeader(param1:QuestHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._640748658taskHeader;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr42:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"taskHeader",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._640748658taskHeader = param1;
         if(_loc3_)
         {
            §§goto(addr36);
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
         addr73:
      }
   }
}

