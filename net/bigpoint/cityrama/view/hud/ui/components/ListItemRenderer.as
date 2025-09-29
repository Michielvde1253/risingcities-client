package net.bigpoint.cityrama.view.hud.ui.components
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
   import net.bigpoint.cityrama.model.menu.vo.IDropDownListItemVo;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   use namespace mx_internal;
   
   public class ListItemRenderer extends ItemRenderer implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _3226745icon:BriskImageDynaLib;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:IDropDownListItemVo;
      
      private var _dataIsDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function ListItemRenderer()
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
            if(!(_loc3_ && _loc3_))
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  addr280:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[4] = 0;
               }
               addr283:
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
                              if(_loc3_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(_loc3_ && Boolean(this))
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[4]);
                              if(!_loc3_)
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(_loc3_ && _loc2_)
                                 {
                                    continue loop2;
                                 }
                              }
                              §§push(§§newactivation());
                              if(_loc3_ && Boolean(this))
                              {
                                 continue;
                              }
                              §§pop().§§slot[4] = §§pop();
                              if(_loc4_ || _loc3_)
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
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!(_loc3_ && Boolean(this)))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_ || _loc2_)
                        {
                           super();
                           if(_loc4_)
                           {
                              mx_internal::_document = this;
                              if(!_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§pop().§§slot[1] = this._ListItemRenderer_bindingsSetup();
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr124:
                                 §§pop().§§slot[3] = this;
                                 if(_loc4_)
                                 {
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    addr171:
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return ListItemRenderer[param1];
                                    },bindings,watchers);
                                    if(_loc3_ && _loc1_)
                                    {
                                    }
                                    addr279:
                                    §§goto(addr280);
                                    §§push(§§newactivation());
                                 }
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              addr209:
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_ && _loc1_)
                              {
                              }
                           }
                           §§push(§§newactivation());
                           if(!(_loc3_ && _loc3_))
                           {
                              §§pop().§§slot[2] = [];
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    §§goto(addr124);
                                 }
                              }
                              §§goto(addr209);
                           }
                           §§goto(addr280);
                        }
                        §§goto(addr283);
                     }
                  }
                  addr241:
                  this.percentWidth = 100;
                  if(_loc4_ || _loc3_)
                  {
                     this.maxHeight = 22;
                     if(_loc4_)
                     {
                        addr256:
                        this.mxmlContent = [this._ListItemRenderer_HGroup1_c(),this._ListItemRenderer_LocaLabel1_i(),this._ListItemRenderer_BriskImageDynaLib4_i()];
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr283);
                  }
                  this.addEventListener("creationComplete",this.___ListItemRenderer_ItemRenderer1_creationComplete);
                  if(_loc4_ || _loc1_)
                  {
                     §§goto(addr279);
                  }
                  §§goto(addr283);
               }
               §§push(§§newactivation());
               if(_loc4_)
               {
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_hud_ui_components_ListItemRendererWatcherSetupUtil");
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                  }
                  §§goto(addr241);
               }
               §§goto(addr280);
            }
            this.autoDrawBackground = false;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr241);
            }
            §§goto(addr256);
         }
         §§pop().§§slot[5]["init"](null);
         if(!_loc3_)
         {
            §§goto(addr171);
         }
         §§goto(addr241);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            ListItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      protected function handleCreationComplete(param1:FlexEvent) : void
      {
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.data = param1;
            if(_loc2_)
            {
            }
            §§goto(addr48);
         }
         if(!RandomUtilities.isEqual(param1,this._data))
         {
            if(!_loc2_)
            {
               addr48:
               this._data = param1 as IDropDownListItemVo;
               if(!_loc2_)
               {
                  addr55:
                  this._dataIsDirty = true;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr67);
               }
               invalidateProperties();
               addr67:
               return;
            }
         }
         §§goto(addr55);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._dataIsDirty);
               if(_loc1_ || _loc2_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr41:
                     if(§§pop())
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        addr120:
                        this.icon.dynaBmpSourceName = this._data.dynaImageName + "_small";
                        if(_loc1_ || _loc2_)
                        {
                           addr130:
                           toolTip = this._data.tooltip;
                        }
                     }
                  }
               }
               §§pop();
               if(_loc1_)
               {
                  §§goto(addr41);
                  §§push(Boolean(this._data));
               }
            }
            return;
         }
         this._dataIsDirty = false;
         if(_loc1_ || Boolean(this))
         {
            this.textLabel.text = this._data.amountString;
            if(_loc1_ || _loc1_)
            {
               §§push(this.icon);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this._data);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(§§pop().dynaLibName);
                     if(!_loc2_)
                     {
                        §§pop().dynaLibName = §§pop();
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr120);
            }
            §§goto(addr130);
         }
         §§goto(addr120);
      }
      
      private function _ListItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.left = 6;
               if(_loc2_)
               {
                  _loc1_.right = 6;
                  if(!_loc3_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.mxmlContent = [this._ListItemRenderer_BriskImageDynaLib1_c(),this._ListItemRenderer_BriskImageDynaLib2_c(),this._ListItemRenderer_BriskImageDynaLib3_c()];
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr92);
         }
         _loc1_.document = this;
         addr92:
         return _loc1_;
      }
      
      private function _ListItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_left";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ListItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr76);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _ListItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_main_hud";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "mainhud_innerbar_right";
               if(_loc3_)
               {
               }
               §§goto(addr44);
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr41:
               _loc1_.document = this;
               §§goto(addr44);
            }
         }
         addr44:
         return _loc1_;
      }
      
      private function _ListItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalCenter = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "fontABlack";
               if(_loc2_)
               {
                  _loc1_.right = 11;
                  if(!_loc3_)
                  {
                     _loc1_.left = 16;
                     if(!_loc3_)
                     {
                        _loc1_.setStyle("color",16777215);
                        if(_loc2_)
                        {
                           _loc1_.setStyle("textAlign","right");
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr89:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr116);
                     }
                  }
               }
               _loc1_.setStyle("fontSize",10);
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr111);
         }
         _loc1_.id = "textLabel";
         if(_loc2_ || _loc2_)
         {
            §§goto(addr89);
         }
         addr111:
         this.textLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr116);
         }
         addr116:
         BindingManager.executeBindings(this,"textLabel",this.textLabel);
         return _loc1_;
      }
      
      private function _ListItemRenderer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.maintainAspectRation = true;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.smoothing = true;
                  if(!_loc3_)
                  {
                     _loc1_.maxWidth = 22;
                     if(_loc2_)
                     {
                     }
                     addr61:
                     _loc1_.left = -5;
                     if(_loc2_)
                     {
                        _loc1_.id = "icon";
                        if(!(_loc3_ && Boolean(this)))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           addr98:
                           this.icon = _loc1_;
                           if(_loc3_ && _loc2_)
                           {
                           }
                        }
                     }
                     BindingManager.executeBindings(this,"icon",this.icon);
                  }
               }
               §§goto(addr114);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr98);
            }
            addr114:
            return _loc1_;
         }
         _loc1_.maxHeight = 17;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr61);
      }
      
      public function ___ListItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _ListItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§pop()[0] = new Binding(this,function():Array
                     {
                        var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                        return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                     },null,"textLabel.filters");
                  }
                  §§goto(addr66);
               }
            }
            §§push(§§newactivation());
         }
         addr66:
         §§pop().§§slot[1];
         return §§pop();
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
               if(!(_loc3_ && Boolean(this)))
               {
                  this._3226745icon = param1;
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
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"icon",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1055687225textLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1055687225textLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
   }
}

