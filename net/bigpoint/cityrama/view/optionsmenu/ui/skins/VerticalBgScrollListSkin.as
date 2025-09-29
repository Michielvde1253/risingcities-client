package net.bigpoint.cityrama.view.optionsmenu.ui.skins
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
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.SolidColor;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.NonScrollingDataGroup;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VScrollBar;
   import spark.layouts.VerticalLayout;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class VerticalBgScrollListSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:NonScrollingDataGroup;
      
      private var _1102509693listBg:Rect;
      
      private var _273241018mainGroup:Group;
      
      private var _792138043offLabel:LocaLabel;
      
      private var _1343925163onLabel:LocaLabel;
      
      private var _1618627376verticalScrollBar:VScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function VerticalBgScrollListSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(!(_loc3_ && _loc1_))
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr105:
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || _loc1_)
                           {
                              §§push(null);
                           }
                        }
                        mx_internal::_document = this;
                        if(_loc4_ || Boolean(this))
                        {
                           addr119:
                           §§push(§§newactivation());
                           if(_loc4_ || _loc3_)
                           {
                              §§pop().§§slot[1] = this._VerticalBgScrollListSkin_bindingsSetup();
                              if(_loc4_)
                              {
                              }
                              addr159:
                              if(_watcherSetupUtil == null)
                              {
                                 addr227:
                                 if(_loc4_ || _loc2_)
                                 {
                                    addr169:
                                    §§push(§§newactivation());
                                    if(!_loc3_)
                                    {
                                       §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_optionsmenu_ui_skins_VerticalBgScrollListSkinWatcherSetupUtil");
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             addr194:
                                             §§pop().§§slot[5]["init"](null);
                                             if(_loc3_ && _loc2_)
                                             {
                                             }
                                             addr313:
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
                                                            if(!_loc4_)
                                                            {
                                                               continue loop0;
                                                            }
                                                            §§push(§§newactivation());
                                                            if(!(_loc4_ || _loc1_))
                                                            {
                                                               continue loop1;
                                                            }
                                                            §§push(§§pop().§§slot[4]);
                                                            if(!(_loc4_ || _loc1_))
                                                            {
                                                               break;
                                                            }
                                                            §§push(uint(§§pop() + 1));
                                                            if(_loc3_)
                                                            {
                                                               break;
                                                            }
                                                            §§push(§§newactivation());
                                                            if(_loc3_)
                                                            {
                                                               continue;
                                                            }
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(_loc4_)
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
                                       }
                                       addr244:
                                       mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          addr266:
                                          this.mxmlContent = [this._VerticalBgScrollListSkin_HGroup1_c()];
                                          if(!_loc3_)
                                          {
                                             addr273:
                                             this.currentState = "normal";
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          states = [new State({
                                             "name":"normal",
                                             "overrides":[]
                                          }),new State({
                                             "name":"disabled",
                                             "overrides":[]
                                          })];
                                          if(_loc4_)
                                          {
                                          }
                                          §§goto(addr313);
                                       }
                                       §§push(§§newactivation());
                                    }
                                 }
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr244);
                                 }
                                 §§goto(addr313);
                              }
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return VerticalBgScrollListSkin[param1];
                              },bindings,watchers);
                              if(_loc4_ || _loc3_)
                              {
                                 §§goto(addr227);
                              }
                              §§goto(addr266);
                           }
                           addr136:
                           §§pop().§§slot[2] = [];
                           if(!(_loc3_ && Boolean(this)))
                           {
                              addr146:
                              §§push(§§newactivation());
                              if(_loc3_ && _loc3_)
                              {
                              }
                              §§goto(addr194);
                           }
                           §§goto(addr273);
                        }
                        this.addEventListener("creationComplete",this.___VerticalBgScrollListSkin_SparkSkin1_creationComplete);
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr266);
                        }
                        §§goto(addr194);
                     }
                  }
                  §§pop().§§slot[4] = 0;
                  §§goto(addr194);
               }
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr136);
               }
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
               }
               §§goto(addr146);
            }
            this.mx_internal::_watchers = [];
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindingsByDestination = {};
               if(!(_loc3_ && _loc1_))
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc4_ || _loc3_)
                  {
                     super();
                     if(!_loc3_)
                     {
                        §§goto(addr105);
                     }
                     §§goto(addr169);
                  }
                  §§goto(addr119);
               }
               §§goto(addr244);
            }
            §§goto(addr266);
         }
         §§pop().§§slot[3] = this;
         if(_loc4_)
         {
            §§goto(addr159);
         }
         §§goto(addr194);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            VerticalBgScrollListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc2_ && Boolean(param1)))
            {
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
         addr49:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.onLabel.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.on");
            if(_loc2_ || Boolean(this))
            {
               this.offLabel.text = LocaUtils.getString("rcl.optionslayer.paperPopup","rcl.optionslayer.paperPopup.off");
            }
         }
      }
      
      private function _VerticalBgScrollListSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.gap = 3;
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._VerticalBgScrollListSkin_Group1_i(),this._VerticalBgScrollListSkin_VScrollBar1_i()];
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr111);
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._VerticalBgScrollListSkin_Rect1_i(),this._VerticalBgScrollListSkin_HGroup2_c(),this._VerticalBgScrollListSkin_NonScrollingDataGroup1_i()];
         if(_loc3_ || _loc2_)
         {
            §§goto(addr68);
         }
         addr68:
         _loc1_.id = "mainGroup";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            this.mainGroup = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr111);
         }
         BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
         addr111:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!_loc3_)
         {
            _loc1_.radiusX = 5;
            if(_loc2_)
            {
               _loc1_.radiusY = 5;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.width = 333;
                  if(!_loc3_)
                  {
                     _loc1_.fill = this._VerticalBgScrollListSkin_SolidColor1_c();
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
                  _loc1_.initialized(this,"listBg");
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
         }
         this.listBg = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"listBg",this.listBg);
         }
         addr86:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.color = 16777215;
         }
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.width = 80;
            if(_loc3_)
            {
            }
            §§goto(addr98);
         }
         _loc1_.gap = 6;
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.top = 30;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.left = 43;
                     if(_loc3_ || Boolean(this))
                     {
                        _loc1_.mxmlContent = [this._VerticalBgScrollListSkin_LocaLabel1_i(),this._VerticalBgScrollListSkin_LocaLabel2_i()];
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr98);
                        }
                     }
                  }
               }
               §§goto(addr108);
            }
         }
         addr98:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               addr108:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "optionsLabel";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 50;
               if(_loc3_)
               {
                  _loc1_.id = "onLabel";
                  if(_loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr74);
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr69:
            this.onLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"onLabel",this.onLabel);
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "optionsLabel";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 50;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "offLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr89);
                     }
                  }
               }
               addr83:
               BindingManager.executeBindings(this,"offLabel",this.offLabel);
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr89);
         }
         this.offLabel = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_NonScrollingDataGroup1_i() : NonScrollingDataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:NonScrollingDataGroup = new NonScrollingDataGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.layout = this._VerticalBgScrollListSkin_VerticalLayout1_c();
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.id = "dataGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr91);
                  }
               }
               §§goto(addr80);
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr80:
            this.dataGroup = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            §§goto(addr91);
         }
         addr91:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc3_)
         {
            _loc1_.gap = 1;
            if(!_loc3_)
            {
               _loc1_.paddingTop = 50;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.paddingLeft = 40;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.useVirtualLayout = false;
         }
         addr61:
         return _loc1_;
      }
      
      private function _VerticalBgScrollListSkin_VScrollBar1_i() : VScrollBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScrollBar = new VScrollBar();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "slimVScrollBar";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "verticalScrollBar";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr84);
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            this.verticalScrollBar = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         BindingManager.executeBindings(this,"verticalScrollBar",this.verticalScrollBar);
         addr84:
         return _loc1_;
      }
      
      public function ___VerticalBgScrollListSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.handleCreationComplete();
         }
      }
      
      private function _VerticalBgScrollListSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§goto(addr83);
            }
            addr83:
            §§push(§§newactivation());
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop().§§slot[1]);
               if(!_loc3_)
               {
                  §§push(0);
                  if(!_loc3_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return dataGroup.contentHeight;
                     },null,"listBg.height");
                     if(_loc2_)
                     {
                        §§push(§§newactivation());
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  addr74:
                  §§pop()[§§pop()] = new Binding(this,null,null,"verticalScrollBar.viewport","mainGroup");
               }
               addr73:
               §§goto(addr74);
               §§push(1);
            }
            return §§pop().§§slot[1];
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         §§goto(addr83);
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : NonScrollingDataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:NonScrollingDataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._385593099dataGroup = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get listBg() : Rect
      {
         return this._1102509693listBg;
      }
      
      public function set listBg(param1:Rect) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1102509693listBg;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listBg",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1102509693listBg = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : Group
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._273241018mainGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get offLabel() : LocaLabel
      {
         return this._792138043offLabel;
      }
      
      public function set offLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._792138043offLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._792138043offLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"offLabel",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get onLabel() : LocaLabel
      {
         return this._1343925163onLabel;
      }
      
      public function set onLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1343925163onLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1343925163onLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"onLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get verticalScrollBar() : VScrollBar
      {
         return this._1618627376verticalScrollBar;
      }
      
      public function set verticalScrollBar(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1618627376verticalScrollBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1618627376verticalScrollBar = param1;
                  if(_loc4_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"verticalScrollBar",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

