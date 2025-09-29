package net.bigpoint.cityrama.view.common.components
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
   import net.bigpoint.cityrama.view.common.components.interfaces.IInactiveItemrendererVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   import spark.filters.GlowFilter;
   
   use namespace mx_internal;
   
   public class PopupTabItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _PopupTabItemRenderer_GlowFilter1:GlowFilter;
      
      private var _2096551116_PopupTabItemRenderer_Group2:Group;
      
      private var _1678082975badgeImageLeft:BriskImageDynaLib;
      
      private var _486625668badgeImageRight:BriskImageDynaLib;
      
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
      
      public function PopupTabItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc1_))
                  {
                     §§push(null);
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr57:
                     §§pop().§§slot[5] = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        this.mx_internal::_bindings = [];
                        if(_loc4_)
                        {
                           this.mx_internal::_watchers = [];
                           if(!_loc3_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!_loc3_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    super();
                                    if(_loc4_)
                                    {
                                       mx_internal::_document = this;
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                    }
                                    addr131:
                                    §§pop().§§slot[2] = [];
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                    addr164:
                                    §§push(§§newactivation());
                                    if(_loc4_ || _loc1_)
                                    {
                                       addr172:
                                       §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_PopupTabItemRendererWatcherSetupUtil");
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                       addr301:
                                       states = [new State({
                                          "name":"normal",
                                          "overrides":[]
                                       }),new State({
                                          "name":"disabled",
                                          "overrides":[]
                                       }),new State({
                                          "name":"selected",
                                          "overrides":[new SetProperty().initializeFromObject({
                                             "target":"_PopupTabItemRenderer_Group2",
                                             "name":"includeInLayout",
                                             "value":true
                                          }),new SetProperty().initializeFromObject({
                                             "target":"_PopupTabItemRenderer_Group2",
                                             "name":"visible",
                                             "value":true
                                          })]
                                       })];
                                       if(_loc3_)
                                       {
                                       }
                                       addr351:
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
                                                      if(_loc3_)
                                                      {
                                                         continue loop0;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc4_)
                                                      {
                                                         continue loop1;
                                                      }
                                                      §§push(§§pop().§§slot[4]);
                                                      if(_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_)
                                                      {
                                                         break;
                                                      }
                                                      §§push(§§newactivation());
                                                      if(!_loc4_)
                                                      {
                                                         continue;
                                                      }
                                                      §§pop().§§slot[4] = §§pop();
                                                      if(!(_loc3_ && _loc1_))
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
                                    addr348:
                                    §§pop().§§slot[4] = 0;
                                    §§goto(addr351);
                                 }
                                 addr211:
                                 _watcherSetupUtil.setup(this,function(param1:String):*
                                 {
                                    return target[param1];
                                 },function(param1:String):*
                                 {
                                    return PopupTabItemRenderer[param1];
                                 },bindings,watchers);
                                 if(_loc4_ || _loc2_)
                                 {
                                 }
                                 addr271:
                                 this.mxmlContent = [this._PopupTabItemRenderer_VGroup1_c(),this._PopupTabItemRenderer_HGroup1_c(),this._PopupTabItemRenderer_BriskImageDynaLib7_i(),this._PopupTabItemRenderer_BriskImageDynaLib8_i()];
                                 if(!_loc3_)
                                 {
                                    addr284:
                                    this.currentState = "normal";
                                    if(_loc4_ || _loc2_)
                                    {
                                    }
                                    §§goto(addr351);
                                 }
                              }
                              mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                              if(!_loc3_)
                              {
                                 addr244:
                                 mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    this.autoDrawBackground = false;
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr301);
                              }
                              §§goto(addr271);
                           }
                           this.addEventListener("click",this.___PopupTabItemRenderer_ItemRenderer1_click);
                           if(_loc4_)
                           {
                              §§goto(addr301);
                           }
                        }
                        §§goto(addr348);
                        §§push(§§newactivation());
                     }
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     §§goto(addr348);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc3_ && _loc1_))
                  {
                     §§goto(addr211);
                  }
                  §§goto(addr284);
               }
               addr141:
               §§push(§§newactivation());
               if(_loc4_ || Boolean(this))
               {
                  addr149:
                  §§pop().§§slot[3] = this;
                  if(_loc4_ || _loc3_)
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr244);
                     }
                     §§goto(addr211);
                  }
               }
               §§goto(addr164);
            }
            §§pop().§§slot[3] = §§pop();
            if(_loc4_)
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr57);
                  §§push(null);
               }
               §§goto(addr172);
            }
            §§goto(addr284);
         }
         §§pop().§§slot[1] = this._PopupTabItemRenderer_bindingsSetup();
         if(_loc4_ || _loc3_)
         {
            §§push(§§newactivation());
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr131);
            }
            §§goto(addr149);
         }
         §§goto(addr141);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            PopupTabItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     return;
                  }
               }
               §§goto(addr48);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._dataIsDirty = true;
                  if(_loc2_ || _loc3_)
                  {
                     this._data = param1 as TabsVo;
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr66);
         }
         invalidateProperties();
         addr66:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._dataIsDirty);
            if(!(_loc2_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     toolTip = this._data.tooltip;
                     if(_loc1_ || _loc1_)
                     {
                        labelDisplay.text = this._data.tabLabel;
                        if(_loc1_ || _loc1_)
                        {
                        }
                        addr198:
                        TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
                        §§goto(addr210);
                     }
                     addr167:
                     TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
                     if(!_loc2_)
                     {
                        TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
                        §§goto(addr179);
                     }
                     §§goto(addr198);
                  }
                  addr153:
                  this._dataIsDirty = false;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr198);
               }
               super.commitProperties();
               if(_loc1_)
               {
                  §§goto(addr167);
               }
               addr179:
               if(_loc1_)
               {
               }
               addr210:
               return;
            }
            addr71:
            if(§§pop())
            {
               if(_loc1_ || _loc1_)
               {
                  §§push(this._data);
                  if(_loc1_)
                  {
                     addr86:
                     if((§§pop() as IInactiveItemrendererVo).isLocked)
                     {
                        if(_loc1_ || Boolean(this))
                        {
                           styleName = "disabled";
                           if(_loc2_)
                           {
                           }
                           addr132:
                           this.showUpsellBadge = true;
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        addr142:
                        §§goto(addr153);
                     }
                  }
                  addr120:
                  if(§§pop().icon)
                  {
                     if(_loc1_)
                     {
                        this.badgeImageLeft.dynaBmpSourceName = this._data.icon;
                        if(_loc1_)
                        {
                           §§goto(addr132);
                        }
                        §§goto(addr153);
                     }
                  }
                  else
                  {
                     this.showUpsellBadge = false;
                     if(_loc1_ || _loc2_)
                     {
                        §§goto(addr153);
                     }
                  }
                  §§goto(addr167);
               }
               §§goto(addr198);
            }
            this.showBadge = this._data.hasNews;
            if(_loc1_ || _loc1_)
            {
               addr118:
               §§goto(addr120);
               §§push(this._data);
            }
            §§goto(addr142);
         }
         styleName = this._data.styleName;
         if(_loc1_)
         {
            §§push(this._data);
            if(!_loc2_)
            {
               §§push(§§pop() is IInactiveItemrendererVo);
               if(!_loc2_)
               {
                  §§goto(addr71);
               }
               §§goto(addr86);
            }
            §§goto(addr120);
         }
         §§goto(addr118);
      }
      
      override public function styleChanged(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.styleChanged(param1);
            if(_loc3_)
            {
               TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
               if(_loc3_ || Boolean(this))
               {
                  TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
                  if(_loc2_)
                  {
                  }
                  §§goto(addr76);
               }
            }
         }
         TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
         addr76:
      }
      
      override protected function stateChanged(param1:String, param2:String, param3:Boolean) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            super.stateChanged(param1,param2,param3);
            if(_loc5_)
            {
            }
            TweenMax.to(this.blendIndicator,0,{"tint":getStyle("blendColor")});
            §§goto(addr52);
         }
         TweenMax.to(this.blendBG,0,{"tint":getStyle("blendColor")});
         if(!(_loc4_ && Boolean(this)))
         {
            §§goto(addr52);
         }
         addr52:
         if(!(_loc4_ && param3))
         {
            TweenMax.to(this.icon,0,{"colorMatrixFilter":{"saturation":getStyle("iconSaturation")}});
         }
      }
      
      override protected function getCurrentRendererState() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(!enabled);
            if(!_loc1_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(this._data);
                           if(_loc2_)
                           {
                              addr58:
                              §§push(§§pop() is IInactiveItemrendererVo);
                              if(_loc2_)
                              {
                                 §§push(§§pop());
                              }
                              §§pop();
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 §§push(this._data);
                              }
                           }
                           §§push((§§pop() as IInactiveItemrendererVo).isLocked);
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr81);
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§goto(addr58);
                  }
               }
               §§goto(addr81);
            }
            addr81:
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            return super.getCurrentRendererState();
            §§push(§§pop());
         }
         return "disabled";
      }
      
      public function set showBadge(param1:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.badgeImageRight.includeInLayout = this.badgeImageRight.visible = param1;
         }
      }
      
      public function get showBadge() : Boolean
      {
         return this.badgeImageRight.includeInLayout;
      }
      
      public function set showUpsellBadge(param1:Boolean) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this.badgeImageLeft.includeInLayout = this.badgeImageLeft.visible = param1;
         }
      }
      
      public function get showUpsellBadge() : Boolean
      {
         return this.badgeImageLeft.includeInLayout;
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(this._data);
            if(_loc3_)
            {
               §§push(§§pop() is IInactiveItemrendererVo);
               if(!_loc2_)
               {
                  §§goto(addr53);
               }
               §§goto(addr44);
            }
            addr44:
            if(§§pop())
            {
               if(_loc2_)
               {
               }
            }
            addr53:
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§push(this._data);
               }
            }
            return;
            §§push((§§pop() as IInactiveItemrendererVo).isLocked);
         }
         param1.stopImmediatePropagation();
         if(!_loc2_)
         {
            param1.stopPropagation();
         }
         §§goto(addr53);
      }
      
      private function _PopupTabItemRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._PopupTabItemRenderer_Group1_c(),this._PopupTabItemRenderer_Group2_i()];
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._PopupTabItemRenderer_BriskImageDynaLib1_c(),this._PopupTabItemRenderer_BriskImageDynaLib2_i()];
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "tab_top";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.blendMode = "overlay";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(!_loc2_)
               {
                  _loc1_.dynaBmpSourceName = "tab_top";
                  if(_loc3_)
                  {
                     _loc1_.id = "blendBG";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr90);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            this.blendBG = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"blendBG",this.blendBG);
         addr90:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.includeInLayout = false;
            if(!_loc3_)
            {
               _loc1_.visible = false;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._PopupTabItemRenderer_BriskImageDynaLib3_c(),this._PopupTabItemRenderer_Group3_c()];
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "_PopupTabItemRenderer_Group2";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                        addr72:
                        this._PopupTabItemRenderer_Group2 = _loc1_;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               addr82:
               BindingManager.executeBindings(this,"_PopupTabItemRenderer_Group2",this._PopupTabItemRenderer_Group2);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr72);
            }
            §§goto(addr82);
         }
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.dynaBmpSourceName = "tab_bottom";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._PopupTabItemRenderer_BriskImageDynaLib4_c(),this._PopupTabItemRenderer_BriskImageDynaLib5_i()];
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.dynaBmpSourceName = "tab_indicator";
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§goto(addr72);
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.blendMode = "overlay";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaLibName = "gui_popups_paperPopup";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.dynaBmpSourceName = "tab_indicator";
                  if(!_loc2_)
                  {
                     _loc1_.id = "blendIndicator";
                     if(_loc3_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr84:
               this.blendIndicator = _loc1_;
               if(_loc3_ || _loc2_)
               {
                  addr94:
                  BindingManager.executeBindings(this,"blendIndicator",this.blendIndicator);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr84);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.width = 174;
            if(!_loc3_)
            {
               _loc1_.maxWidth = 174;
               if(!_loc3_)
               {
                  _loc1_.paddingLeft = 4;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.paddingRight = 4;
                     if(!_loc3_)
                     {
                        _loc1_.height = 33;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.paddingTop = 5;
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr114);
                     }
                     addr95:
                     _loc1_.mxmlContent = [this._PopupTabItemRenderer_BriskImageDynaLib6_i(),this._PopupTabItemRenderer_LocaLabel1_i()];
                     if(!_loc3_)
                     {
                        addr104:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                              §§goto(addr114);
                           }
                        }
                     }
                     §§goto(addr114);
                  }
                  addr71:
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr114);
               }
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.filters = [this._PopupTabItemRenderer_GlowFilter1_i()];
                  if(!_loc3_)
                  {
                     §§goto(addr95);
                  }
                  §§goto(addr104);
               }
               §§goto(addr114);
            }
         }
         _loc1_.paddingBottom = 2;
         if(!_loc3_)
         {
            §§goto(addr71);
         }
         addr114:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_GlowFilter1_i() : GlowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GlowFilter = new GlowFilter();
         if(!_loc2_)
         {
            _loc1_.blurX = 5;
            if(!_loc2_)
            {
               _loc1_.blurY = 5;
               if(_loc2_)
               {
               }
               §§goto(addr54);
            }
         }
         _loc1_.strength = 7;
         if(!_loc2_)
         {
            this._PopupTabItemRenderer_GlowFilter1 = _loc1_;
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr54:
         BindingManager.executeBindings(this,"_PopupTabItemRenderer_GlowFilter1",this._PopupTabItemRenderer_GlowFilter1);
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "icon";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr74);
               }
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            addr64:
            this.icon = _loc1_;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr74);
         }
         addr74:
         BindingManager.executeBindings(this,"icon",this.icon);
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "tabLabel";
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.percentWidth = 95;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "labelDisplay";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                           §§goto(addr93);
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
                  §§goto(addr93);
               }
            }
            §§goto(addr88);
         }
         labelDisplay = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr88:
            BindingManager.executeBindings(this,"labelDisplay",labelDisplay);
            §§goto(addr93);
         }
         addr93:
         return _loc1_;
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = -5;
            if(_loc3_)
            {
               _loc1_.right = -5;
               if(_loc3_)
               {
                  _loc1_.dynaBmpSourceName = "symbol_new_small";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.dynaLibName = "gui_ui_questSide";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr115);
                  }
               }
               §§goto(addr109);
            }
            _loc1_.includeInLayout = false;
            if(_loc3_ || _loc2_)
            {
               _loc1_.visible = false;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "badgeImageRight";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr109);
               }
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr94:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr104:
                  this.badgeImageRight = _loc1_;
                  if(_loc3_)
                  {
                     addr109:
                     BindingManager.executeBindings(this,"badgeImageRight",this.badgeImageRight);
                     §§goto(addr115);
                  }
               }
               addr115:
               return _loc1_;
            }
            §§goto(addr109);
         }
         §§goto(addr104);
      }
      
      private function _PopupTabItemRenderer_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.top = -5;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = -5;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr104);
            }
            _loc1_.includeInLayout = false;
            if(_loc3_ || _loc2_)
            {
            }
            addr94:
            this.badgeImageLeft = _loc1_;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr104);
         }
         _loc1_.visible = false;
         if(_loc3_)
         {
            _loc1_.id = "badgeImageLeft";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr104);
            }
            addr104:
            BindingManager.executeBindings(this,"badgeImageLeft",this.badgeImageLeft);
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      public function ___PopupTabItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.clickHandler(param1);
         }
      }
      
      private function _PopupTabItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc2_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc3_))
            {
               §§push(§§newactivation());
               if(_loc2_)
               {
               }
               addr112:
               return §§pop().§§slot[1];
               addr111:
            }
            addr110:
            §§goto(addr111);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(0);
            if(_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():uint
               {
                  return getStyle("glowHighlight");
               },null,"_PopupTabItemRenderer_GlowFilter1.color");
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(§§pop().§§slot[1]);
                     if(!_loc2_)
                     {
                        §§push(1);
                        if(_loc3_ || _loc1_)
                        {
                           §§pop()[§§pop()] = new Binding(this,function():String
                           {
                              var _loc1_:* = getStyle("iconLibName");
                              return _loc1_ == undefined ? null : String(_loc1_);
                           },null,"icon.dynaLibName");
                           if(_loc3_)
                           {
                           }
                           §§goto(addr110);
                        }
                     }
                  }
                  §§goto(addr111);
               }
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr112);
            }
            addr103:
            §§pop()[§§pop()] = new Binding(this,function():String
            {
               var _loc1_:* = getStyle("iconImageName");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"icon.dynaBmpSourceName");
            §§goto(addr110);
         }
         §§goto(addr103);
         §§push(2);
      }
      
      [Bindable(event="propertyChange")]
      public function get _PopupTabItemRenderer_Group2() : Group
      {
         return this._2096551116_PopupTabItemRenderer_Group2;
      }
      
      public function set _PopupTabItemRenderer_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2096551116_PopupTabItemRenderer_Group2;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._2096551116_PopupTabItemRenderer_Group2 = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_PopupTabItemRenderer_Group2",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImageLeft() : BriskImageDynaLib
      {
         return this._1678082975badgeImageLeft;
      }
      
      public function set badgeImageLeft(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1678082975badgeImageLeft;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1678082975badgeImageLeft = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImageLeft",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeImageRight() : BriskImageDynaLib
      {
         return this._486625668badgeImageRight;
      }
      
      public function set badgeImageRight(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._486625668badgeImageRight;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._486625668badgeImageRight = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeImageRight",_loc2_,param1));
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
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._30353322blendBG;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendBG",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._30353322blendBG = param1;
         if(_loc3_)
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
      public function get blendIndicator() : BriskImageDynaLib
      {
         return this._751105858blendIndicator;
      }
      
      public function set blendIndicator(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._751105858blendIndicator;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._751105858blendIndicator = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"blendIndicator",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get icon() : BriskImageDynaLib
      {
         return this._3226745icon;
      }
      
      public function set icon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3226745icon;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._3226745icon = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
            }
         }
      }
   }
}

