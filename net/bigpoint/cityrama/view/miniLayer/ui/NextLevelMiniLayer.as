package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.level.vo.LevelUpVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.NextLevelUpRewardItemListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class NextLevelMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _1440288096rewardItemList:List;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _levelData:LevelUpVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function NextLevelMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc4_ && _loc2_))
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  addr136:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_NextLevelMiniLayerWatcherSetupUtil");
                  if(_loc3_)
                  {
                     addr143:
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[5]["init"](null);
                        addr146:
                        if(!(_loc4_ && _loc1_))
                        {
                           addr170:
                           _watcherSetupUtil.setup(this,function(param1:String):*
                           {
                              return target[param1];
                           },function(param1:String):*
                           {
                              return NextLevelMiniLayer[param1];
                           },bindings,watchers);
                           if(_loc4_ && _loc2_)
                           {
                           }
                           addr225:
                           this.width = 540;
                           if(!_loc4_)
                           {
                              addr230:
                              this.height = 313;
                              if(_loc4_)
                              {
                              }
                              addr253:
                              §§push(§§newactivation());
                           }
                           this.showAttentionSign = false;
                           if(_loc3_)
                           {
                              addr240:
                              this.mxmlContentFactory = new DeferredInstanceFromFunction(this._NextLevelMiniLayer_Array1_c);
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              addr257:
                              loop0:
                              while(true)
                              {
                                 §§push(§§newactivation());
                                 loop1:
                                 while(true)
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    loop2:
                                    while(true)
                                    {
                                       §§push(§§newactivation());
                                       while(true)
                                       {
                                          if(§§pop() < §§pop().§§slot[1].length)
                                          {
                                             Binding(bindings[i]).execute();
                                             if(_loc4_ && _loc3_)
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(!(_loc3_ || _loc1_))
                                             {
                                                continue loop1;
                                             }
                                             §§push(§§pop().§§slot[4]);
                                             if(!(_loc4_ && _loc3_))
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(_loc4_ && _loc2_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(_loc4_ && _loc1_)
                                             {
                                                continue;
                                             }
                                             §§pop().§§slot[4] = §§pop();
                                             if(!_loc4_)
                                             {
                                                break;
                                             }
                                          }
                                          return;
                                       }
                                       continue loop0;
                                    }
                                 }
                              }
                           }
                           §§goto(addr253);
                        }
                        addr208:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(_loc3_)
                        {
                           §§goto(addr225);
                        }
                        §§goto(addr230);
                     }
                     addr254:
                     §§pop().§§slot[4] = 0;
                     §§goto(addr257);
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr208);
                  }
                  §§goto(addr240);
               }
               addr88:
               §§push(§§newactivation());
               if(_loc3_ || _loc2_)
               {
               }
               §§pop().§§slot[3] = this;
               if(!_loc4_)
               {
                  addr123:
                  if(_watcherSetupUtil == null)
                  {
                     if(!_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc1_))
                        {
                           §§goto(addr136);
                        }
                        §§goto(addr254);
                     }
                     §§goto(addr240);
                  }
               }
               §§goto(addr170);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || _loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!(_loc4_ && _loc3_))
                        {
                           super();
                           if(_loc3_)
                           {
                              mx_internal::_document = this;
                              if(!_loc4_)
                              {
                                 §§goto(addr88);
                              }
                           }
                        }
                        addr102:
                        §§push(§§newactivation());
                        if(!(_loc4_ && _loc3_))
                        {
                           §§pop().§§slot[2] = [];
                           if(!_loc4_)
                           {
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§goto(addr88);
                              }
                              §§goto(addr254);
                           }
                           §§goto(addr123);
                        }
                        §§goto(addr146);
                     }
                     §§goto(addr136);
                  }
                  §§goto(addr170);
               }
               §§goto(addr240);
            }
            §§goto(addr143);
         }
         §§pop().§§slot[1] = this._NextLevelMiniLayer_bindingsSetup();
         if(_loc3_)
         {
            §§goto(addr102);
         }
         §§goto(addr136);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            NextLevelMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(Boolean(this._levelData));
               if(_loc1_)
               {
                  addr41:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(this._isDirty);
                           if(_loc2_)
                           {
                           }
                        }
                        addr49:
                        this._isDirty = false;
                        if(!_loc2_)
                        {
                           this.title = LocaUtils.getString("rcl.miniLayer.level","rcl.miniLayer.level.title").toUpperCase();
                           if(!_loc2_)
                           {
                              addr70:
                              this.flavourText.text = LocaUtils.getString("rcl.miniLayer.level","rcl.miniLayer.level.flavour");
                              if(_loc1_)
                              {
                                 §§push(this.okButton);
                                 if(_loc1_)
                                 {
                                    §§push(LocaUtils.getString("rcl.miniLayer.level","rcl.miniLayer.level.button"));
                                    if(_loc1_)
                                    {
                                       §§pop().label = §§pop();
                                       if(_loc1_ || _loc1_)
                                       {
                                          this.rewardItemList.dataProvider = this._levelData.rewards;
                                          if(_loc1_ || _loc2_)
                                          {
                                          }
                                       }
                                    }
                                    addr123:
                                    §§pop().toolTip = §§pop();
                                 }
                                 addr119:
                                 §§goto(addr123);
                                 §§push(LocaUtils.getString("rcl.tooltips.miniLayer","rcl.tooltips.miniLayer.levelPreview.button"));
                              }
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§goto(addr49);
                     }
                     §§goto(addr70);
                  }
               }
               §§goto(addr41);
               §§push(§§pop());
            }
            return;
         }
         §§goto(addr119);
         §§push(this.okButton);
      }
      
      public function setData(param1:LevelUpVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._levelData))
            {
               if(!_loc3_)
               {
                  this._isDirty = true;
                  if(_loc2_ || Boolean(param1))
                  {
                  }
                  addr50:
                  invalidateProperties();
               }
            }
            §§goto(addr52);
         }
         this._levelData = param1;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr50);
         }
         addr52:
      }
      
      private function _NextLevelMiniLayer_Array1_c() : Array
      {
         return [this._NextLevelMiniLayer_VGroup1_c(),this._NextLevelMiniLayer_BriskImageDynaLib1_c()];
      }
      
      private function _NextLevelMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.paddingTop = 8;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               addr79:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr89:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.gap = -10;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._NextLevelMiniLayer_LocaLabel1_i(),this._NextLevelMiniLayer_Group1_c(),this._NextLevelMiniLayer_MultistateButton1_i()];
            if(!_loc3_)
            {
               §§goto(addr79);
            }
         }
         §§goto(addr89);
      }
      
      private function _NextLevelMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.height = 50;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentWidth = 90;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.styleName = "miniLayerFlavourText";
                  if(_loc2_)
                  {
                     _loc1_.id = "flavourText";
                     if(_loc2_)
                     {
                     }
                     addr88:
                     this.flavourText = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr88);
            }
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
         }
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._NextLevelMiniLayer_List1_i(),this._NextLevelMiniLayer_UiInfolayerAlignmentLine1_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._NextLevelMiniLayer_ClassFactory1_c();
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.width = 455;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.setStyle("skinClass",NextLevelUpRewardItemListSkin);
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr102);
               }
               _loc1_.id = "rewardItemList";
               if(_loc3_ || Boolean(this))
               {
               }
               addr96:
               BindingManager.executeBindings(this,"rewardItemList",this.rewardItemList);
               §§goto(addr102);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr102);
            }
         }
         this.rewardItemList = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr96);
         }
         addr102:
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 70;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.lineId = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "uiInfolayerAlignmentLine";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr110);
                     }
                     addr99:
                     this.uiInfolayerAlignmentLine = _loc1_;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr110);
                  }
               }
            }
            §§goto(addr104);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr99);
         }
         addr104:
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         addr110:
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 204;
            if(!_loc3_)
            {
               _loc1_.libNameLeft = "gui_popups_miniLayer";
               if(_loc3_)
               {
               }
               §§goto(addr83);
            }
         }
         _loc1_.id = "okButton";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
         }
         this.okButton = _loc1_;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr83);
         }
         addr83:
         BindingManager.executeBindings(this,"okButton",this.okButton);
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(_loc2_ || _loc2_)
         {
            _loc1_.left = 9;
            if(!_loc3_)
            {
               _loc1_.top = -66;
               if(_loc2_)
               {
                  §§goto(addr63);
               }
               §§goto(addr73);
            }
         }
         addr63:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               addr73:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _NextLevelMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc3_)
               {
               }
               addr76:
               return §§pop().§§slot[1];
               addr75:
            }
            addr74:
            §§goto(addr75);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc1_)
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr74);
         }
         §§goto(addr76);
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1641788370okButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1641788370okButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardItemList() : List
      {
         return this._1440288096rewardItemList;
      }
      
      public function set rewardItemList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1440288096rewardItemList;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1440288096rewardItemList = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardItemList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
   }
}

