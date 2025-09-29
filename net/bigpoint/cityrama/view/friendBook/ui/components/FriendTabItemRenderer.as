package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import com.greensock.TweenMax;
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   import spark.filters.GlowFilter;
   
   use namespace mx_internal;
   
   public class FriendTabItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _FriendTabItemRenderer_GlowFilter1:GlowFilter;
      
      private var _662691964_FriendTabItemRenderer_Group2:Group;
      
      private var _1060367224badgeImage:BriskImageDynaLib;
      
      private var _30353322blendBG:BriskImageDynaLib;
      
      private var _751105858blendIndicator:BriskImageDynaLib;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:TabsVo;
      
      private var _dataIsDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function FriendTabItemRenderer()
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
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc4_)
                        {
                           addr172:
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_)
                           {
                              addr191:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return FriendTabItemRenderer[param1];
                              },bindings,watchers);
                              if(_loc3_)
                              {
                              }
                              addr282:
                              states = [new State({
                                 "name":"normal",
                                 "overrides":[]
                              }),new State({
                                 "name":"disabled",
                                 "overrides":[]
                              }),new State({
                                 "name":"selected",
                                 "overrides":[new SetProperty().initializeFromObject({
                                    "target":"_FriendTabItemRenderer_Group2",
                                    "name":"includeInLayout",
                                    "value":true
                                 }),new SetProperty().initializeFromObject({
                                    "target":"_FriendTabItemRenderer_Group2",
                                    "name":"visible",
                                    "value":true
                                 })]
                              })];
                              if(_loc4_)
                              {
                                 addr329:
                                 i = 0;
                              }
                              addr332:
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
                                       while(§§pop() < §§pop().§§slot[1].length)
                                       {
                                          Binding(bindings[i]).execute();
                                          if(!_loc4_)
                                          {
                                             break;
                                          }
                                          §§push(§§newactivation());
                                          if(!_loc3_)
                                          {
                                             §§push(§§pop().§§slot[4]);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(_loc3_)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(_loc4_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                continue loop0;
                                             }
                                             continue;
                                          }
                                          continue loop1;
                                       }
                                       return;
                                    }
                                 }
                              }
                           }
                           addr202:
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(!(_loc3_ && _loc2_))
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc4_ || _loc3_)
                              {
                                 addr246:
                                 this.autoDrawBackground = false;
                                 if(_loc3_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr332);
                              }
                              addr272:
                              this.currentState = "normal";
                              if(_loc3_ && _loc2_)
                              {
                              }
                              §§goto(addr282);
                           }
                           this.mxmlContent = [this._FriendTabItemRenderer_VGroup1_c(),this._FriendTabItemRenderer_HGroup1_c(),this._FriendTabItemRenderer_BriskImageDynaLib7_i()];
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr272);
                           }
                           §§goto(addr282);
                        }
                        addr113:
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           §§pop().§§slot[2] = [];
                           if(_loc4_)
                           {
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr272);
                        }
                        §§goto(addr329);
                     }
                  }
                  addr107:
                  §§pop().§§slot[1] = this._FriendTabItemRenderer_bindingsSetup();
                  if(_loc4_)
                  {
                     §§goto(addr113);
                  }
                  §§goto(addr329);
               }
               addr99:
               §§push(§§newactivation());
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr107);
               }
               §§goto(addr329);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc1_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(!_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_ && _loc3_)
                              {
                              }
                              §§goto(addr272);
                           }
                        }
                        §§goto(addr113);
                     }
                  }
                  §§goto(addr282);
               }
               §§goto(addr191);
            }
            §§goto(addr99);
         }
         §§pop().§§slot[3] = this;
         if(_loc4_ || _loc1_)
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || Boolean(this))
                  {
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_friendBook_ui_components_FriendTabItemRendererWatcherSetupUtil");
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(§§newactivation());
                        if(_loc4_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr329);
                  }
                  §§goto(addr172);
               }
               §§goto(addr246);
            }
            §§goto(addr191);
         }
         §§goto(addr202);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            FriendTabItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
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
         if(_loc1_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(RandomUtilities.isUnEqual(this._data,param1))
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._dataIsDirty = true;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               this._data = param1 as TabsVo;
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         invalidateProperties();
         addr67:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._dataIsDirty);
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop());
               if(!(_loc1_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§pop();
               if(_loc1_ && _loc1_)
               {
               }
               TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
               §§goto(addr127);
            }
            §§goto(addr48);
         }
         addr48:
         if(§§pop())
         {
            if(_loc2_)
            {
               labelDisplay.text = this._data.tabLabel;
               if(!_loc1_)
               {
                  this.enabled = this._data.enabled;
                  if(!_loc1_)
                  {
                     styleName = this._data.styleName;
                     if(!_loc1_)
                     {
                        this.showBadge = this._data.hasNews;
                        if(_loc2_ || Boolean(this))
                        {
                           this._dataIsDirty = false;
                           if(_loc2_ || _loc1_)
                           {
                           }
                        }
                     }
                     §§goto(addr127);
                  }
               }
               §§goto(addr127);
            }
            addr110:
            TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
            if(!(_loc1_ && Boolean(this)))
            {
               §§goto(addr127);
            }
            §§goto(addr151);
         }
         super.commitProperties();
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr110);
         }
         addr127:
         if(!(_loc1_ && _loc1_))
         {
            addr151:
            TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
         }
         Boolean(this._data);
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.styleChanged(param1);
            if(_loc3_ || Boolean(param1))
            {
               TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
               if(!(_loc2_ && Boolean(param1)))
               {
                  TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
            }
         }
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            super.stateChanged(param1,param2,param3);
            if(_loc4_ || Boolean(this))
            {
               TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
               if(_loc4_)
               {
                  TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
                  if(_loc5_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr82);
         }
         TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
         addr82:
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!enabled)
            {
               if(_loc1_)
               {
                  return "disabled";
               }
            }
         }
         return super.getCurrentRendererState();
      }
      
      public function set showBadge(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            this.badgeImage.includeInLayout = this.badgeImage.visible = param1;
         }
      }
      
      public function get showBadge() : Boolean
      {
         return this.badgeImage.includeInLayout;
      }
      
      override public function set selected(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.selected = param1;
         }
      }
      
      private function _FriendTabItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "top";
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._FriendTabItemRenderer_Group1_c(),this._FriendTabItemRenderer_Group2_i()];
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr80);
         }
         _loc1_.document = this;
         addr80:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._FriendTabItemRenderer_BriskImageDynaLib1_c(),this._FriendTabItemRenderer_BriskImageDynaLib2_i()];
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr65);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr65:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "tabsystem_top_grey";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.blendMode = "overlay";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_FriendBook";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.dynaBmpSourceName = "tabsystem_top_grey";
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "blendBG";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr103);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr93:
            this.blendBG = _loc1_;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr103);
         }
         addr103:
         BindingManager.executeBindings(this,"blendBG",this.blendBG);
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
            }
            §§goto(addr93);
         }
         _loc1_.visible = false;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._FriendTabItemRenderer_BriskImageDynaLib3_c(),this._FriendTabItemRenderer_Group3_c()];
            if(_loc3_)
            {
               _loc1_.id = "_FriendTabItemRenderer_Group2";
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(_loc3_ || _loc3_)
         {
            addr83:
            this._FriendTabItemRenderer_Group2 = _loc1_;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr93);
         }
         addr93:
         BindingManager.executeBindings(this,"_FriendTabItemRenderer_Group2",this._FriendTabItemRenderer_Group2);
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaLibName = "gui_popups_FriendBook";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.dynaBmpSourceName = "tabsystem_bottom_grey";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.top = 0;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._FriendTabItemRenderer_BriskImageDynaLib4_c(),this._FriendTabItemRenderer_BriskImageDynaLib5_i()];
         if(_loc3_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_FriendBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "tabsystem_indicator_grey";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.blendMode = "overlay";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_FriendBook";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaBmpSourceName = "tabsystem_indicator_grey";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            addr98:
            BindingManager.executeBindings(this,"blendIndicator",this.blendIndicator);
            §§goto(addr104);
         }
         _loc1_.id = "blendIndicator";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr104);
               }
            }
            this.blendIndicator = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr98);
      }
      
      private function _FriendTabItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 183;
            if(_loc2_ || Boolean(this))
            {
            }
            addr44:
            _loc1_.paddingRight = 0;
            if(!_loc3_)
            {
               addr49:
               _loc1_.height = 36;
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr86);
            }
            _loc1_.top = 2;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                     addr86:
                     _loc1_.filters = [this._FriendTabItemRenderer_GlowFilter1_i()];
                     if(!_loc3_)
                     {
                        _loc1_.mxmlContent = [this._FriendTabItemRenderer_BriskImageDynaLib6_i(),this._FriendTabItemRenderer_LocaLabel1_i()];
                        addr93:
                        if(_loc3_ && _loc3_)
                        {
                        }
                        §§goto(addr127);
                     }
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           addr124:
                           _loc1_.document = this;
                        }
                     }
                     addr127:
                     return _loc1_;
                  }
                  §§goto(addr124);
               }
            }
            §§goto(addr93);
         }
         _loc1_.paddingLeft = 0;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr44);
         }
         §§goto(addr49);
      }
      
      private function _FriendTabItemRenderer_GlowFilter1_i() : GlowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GlowFilter = new GlowFilter();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.blurX = 5;
            if(_loc2_)
            {
               _loc1_.blurY = 5;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.strength = 7;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this._FriendTabItemRenderer_GlowFilter1 = _loc1_;
               if(!_loc3_)
               {
                  BindingManager.executeBindings(this,"_FriendTabItemRenderer_GlowFilter1",this._FriendTabItemRenderer_GlowFilter1);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "icon";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
         }
         this.icon = _loc1_;
         if(_loc2_ || _loc2_)
         {
            BindingManager.executeBindings(this,"icon",this.icon);
         }
         addr74:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "tabLabel";
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_ || _loc3_)
               {
               }
               addr79:
               BindingManager.executeBindings(this,"labelDisplay",labelDisplay);
            }
            §§goto(addr84);
         }
         _loc1_.id = "labelDisplay";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               §§goto(addr84);
            }
         }
         labelDisplay = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr79);
         }
         addr84:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = -5;
            if(_loc2_ || _loc2_)
            {
               _loc1_.right = -5;
               if(_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "symbol_new_small";
                  if(_loc2_)
                  {
                     _loc1_.dynaLibName = "gui_ui_questSide";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr81:
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr114);
                        }
                     }
                  }
                  addr108:
                  BindingManager.executeBindings(this,"badgeImage",this.badgeImage);
                  §§goto(addr114);
               }
               §§goto(addr66);
            }
            _loc1_.includeInLayout = false;
            if(!_loc3_)
            {
               addr66:
               _loc1_.visible = false;
               if(_loc2_ || Boolean(this))
               {
                  addr76:
                  _loc1_.id = "badgeImage";
                  if(_loc2_)
                  {
                     §§goto(addr81);
                  }
               }
               §§goto(addr114);
            }
            §§goto(addr76);
         }
         this.badgeImage = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr108);
         }
         addr114:
         return _loc1_;
      }
      
      private function _FriendTabItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
                  §§goto(addr121);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_)
               {
                  addr111:
                  §§goto(addr112);
                  §§push(2);
               }
               addr121:
               §§push(§§pop().§§slot[1]);
               if(_loc2_ || Boolean(this))
               {
                  addr112:
                  §§push(0);
                  if(_loc2_ || Boolean(this))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return getStyle("glowHighlight");
                     },null,"_FriendTabItemRenderer_GlowFilter1.color");
                     if(_loc2_)
                     {
                     }
                     addr105:
                     §§push(§§newactivation());
                     if(_loc2_)
                     {
                     }
                     addr120:
                     §§push(§§pop().§§slot[1]);
                  }
                  §§pop()[§§pop()] = new Binding(this,function():String
                  {
                     var _loc1_:* = getStyle("iconImageName");
                     return _loc1_ == undefined ? null : String(_loc1_);
                  },null,"icon.dynaBmpSourceName");
                  §§goto(addr120);
                  §§push(§§newactivation());
               }
               return §§pop();
            }
            §§push(§§newactivation());
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr120);
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc3_ && _loc3_))
         {
            §§push(1);
            if(_loc2_ || _loc2_)
            {
               §§pop()[§§pop()] = new Binding(this,function():String
               {
                  var _loc1_:* = getStyle("iconLibName");
                  return _loc1_ == undefined ? null : String(_loc1_);
               },null,"icon.dynaLibName");
               if(!_loc3_)
               {
                  §§goto(addr105);
               }
            }
            §§goto(addr112);
         }
         §§goto(addr111);
      }
      
      [Bindable(event="propertyChange")]
      public function get _FriendTabItemRenderer_Group2() : Group
      {
         return this._662691964_FriendTabItemRenderer_Group2;
      }
      
      public function set _FriendTabItemRenderer_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._662691964_FriendTabItemRenderer_Group2;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._662691964_FriendTabItemRenderer_Group2 = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_FriendTabItemRenderer_Group2",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImage() : BriskImageDynaLib
      {
         return this._1060367224badgeImage;
      }
      
      public function set badgeImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1060367224badgeImage;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1060367224badgeImage = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImage",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get blendBG() : BriskImageDynaLib
      {
         return this._30353322blendBG;
      }
      
      public function set blendBG(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._30353322blendBG;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._30353322blendBG = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendBG",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get blendIndicator() : BriskImageDynaLib
      {
         return this._751105858blendIndicator;
      }
      
      public function set blendIndicator(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._751105858blendIndicator;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._751105858blendIndicator = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendIndicator",_loc2_,param1));
               }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._3226745icon = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

