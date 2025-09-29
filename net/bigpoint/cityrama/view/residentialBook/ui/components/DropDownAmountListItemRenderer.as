package net.bigpoint.cityrama.view.residentialBook.ui.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.DropDownAmountListItemVo;
   import net.bigpoint.cityrama.view.common.FilterUtils;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   use namespace mx_internal;
   
   public class DropDownAmountListItemRenderer extends ItemRenderer implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1229015684amountLabel:LocaLabel;
      
      private var _320749718categoryLabel:LocaLabel;
      
      private var _1671708693labelGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:DropDownAmountListItemVo;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function DropDownAmountListItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc1_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               addr264:
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_ || _loc2_)
                  {
                     §§push(null);
                  }
               }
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
                              if(!(_loc4_ || _loc1_))
                              {
                                 continue loop0;
                              }
                              §§push(§§newactivation());
                              if(!(_loc4_ || Boolean(this)))
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[4]);
                              if(_loc3_ && Boolean(this))
                              {
                                 break;
                              }
                              §§push(uint(§§pop() + 1));
                              if(_loc3_ && _loc1_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                                 continue;
                              }
                              §§pop().§§slot[4] = §§pop();
                              if(_loc4_ || _loc2_)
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
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc2_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && _loc3_))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(_loc4_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    §§pop().§§slot[1] = this._DropDownAmountListItemRenderer_bindingsSetup();
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§pop().§§slot[2] = [];
                                          if(!_loc3_)
                                          {
                                             §§push(§§newactivation());
                                             if(!_loc3_)
                                             {
                                                §§pop().§§slot[3] = this;
                                                if(!_loc3_)
                                                {
                                                   if(_watcherSetupUtil == null)
                                                   {
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                      }
                                                   }
                                                }
                                                addr187:
                                                mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                                if(_loc4_ || _loc2_)
                                                {
                                                   mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                                   if(!_loc3_)
                                                   {
                                                      this.autoDrawBackground = false;
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                }
                                             }
                                          }
                                       }
                                       addr261:
                                       §§pop().§§slot[4] = 0;
                                    }
                                 }
                              }
                           }
                           §§goto(addr264);
                        }
                        addr176:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return DropDownAmountListItemRenderer[param1];
                        },bindings,watchers);
                        if(!_loc3_)
                        {
                           §§goto(addr187);
                        }
                     }
                     addr241:
                     this.maxHeight = 22;
                     if(_loc4_ || _loc3_)
                     {
                        addr251:
                        this.mxmlContent = [this._DropDownAmountListItemRenderer_HGroup1_c(),this._DropDownAmountListItemRenderer_HGroup2_i()];
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr264);
                  }
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                  }
                  §§goto(addr261);
               }
               this.percentWidth = 100;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr241);
               }
               §§goto(addr251);
            }
            §§goto(addr261);
            §§push(§§newactivation());
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_residentialBook_ui_components_DropDownAmountListItemRendererWatcherSetupUtil");
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[5]["init"](null);
               if(_loc4_ || Boolean(this))
               {
               }
               §§goto(addr187);
            }
            §§goto(addr261);
         }
         §§goto(addr176);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            DropDownAmountListItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && Boolean(param1))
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
         if(!(_loc2_ && _loc1_))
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
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_)
               {
               }
               addr64:
               invalidateProperties();
            }
            §§goto(addr66);
         }
         super.data = param1;
         if(_loc2_ || Boolean(param1))
         {
            this._data = param1 as DropDownAmountListItemVo;
            if(!(_loc3_ && _loc3_))
            {
               this._isDirty = true;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         addr66:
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
               §§push(this._isDirty);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                     addr58:
                     if(§§pop())
                     {
                        if(_loc1_ || Boolean(this))
                        {
                           this._isDirty = false;
                           if(_loc1_)
                           {
                           }
                        }
                        this.categoryLabel.text = this._data.categoryLabel;
                        if(!(_loc2_ && _loc1_))
                        {
                           this.amountLabel.text = LocaUtils.getThousendSeperatedNumber(this._data.categoryAmount);
                        }
                     }
                     §§goto(addr99);
                  }
               }
               §§pop();
               if(_loc2_ && _loc1_)
               {
               }
               addr99:
               return;
            }
         }
         §§goto(addr58);
         §§push(Boolean(this._data));
      }
      
      private function _DropDownAmountListItemRenderer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.left = 6;
               if(_loc2_ && _loc2_)
               {
               }
               _loc1_.mxmlContent = [this._DropDownAmountListItemRenderer_BriskImageDynaLib1_c(),this._DropDownAmountListItemRenderer_BriskImageDynaLib2_c(),this._DropDownAmountListItemRenderer_BriskImageDynaLib3_c()];
               addr62:
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr95);
            }
            _loc1_.right = 6;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc2_)
               {
               }
               addr95:
               _loc1_.document = this;
               return _loc1_;
            }
            §§goto(addr62);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr62);
            }
         }
         §§goto(addr62);
      }
      
      private function _DropDownAmountListItemRenderer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "sorting_bar_left";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _DropDownAmountListItemRenderer_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(_loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.dynaBmpSourceName = "sorting_bar_middle";
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _DropDownAmountListItemRenderer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_improvements";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "sorting_bar_right";
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr66);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _DropDownAmountListItemRenderer_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.height = 18;
                     if(_loc3_ && _loc2_)
                     {
                     }
                     addr76:
                     _loc1_.paddingRight = 12;
                     if(!_loc3_)
                     {
                        addr81:
                        _loc1_.mxmlContent = [this._DropDownAmountListItemRenderer_LocaLabel1_i(),this._DropDownAmountListItemRenderer_LocaLabel2_i()];
                        if(_loc3_)
                        {
                        }
                        addr112:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                           addr117:
                           this.labelGroup = _loc1_;
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        BindingManager.executeBindings(this,"labelGroup",this.labelGroup);
                     }
                     §§goto(addr133);
                  }
               }
               addr100:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr112);
                  }
                  addr133:
                  return _loc1_;
               }
               §§goto(addr117);
            }
            _loc1_.id = "labelGroup";
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr100);
            }
            §§goto(addr112);
         }
         _loc1_.paddingLeft = 12;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr76);
         }
         §§goto(addr81);
      }
      
      private function _DropDownAmountListItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.bottom = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "elevenWhiteLeft";
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr104:
               BindingManager.executeBindings(this,"categoryLabel",this.categoryLabel);
            }
            §§goto(addr110);
         }
         _loc1_.maxDisplayedLines = 1;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.id = "categoryLabel";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr104);
            }
            §§goto(addr110);
         }
         this.categoryLabel = _loc1_;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr104);
         }
         addr110:
         return _loc1_;
      }
      
      private function _DropDownAmountListItemRenderer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 1;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.styleName = "elevenWhiteRight";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.text = "0";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr93:
                  BindingManager.executeBindings(this,"amountLabel",this.amountLabel);
                  §§goto(addr99);
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr99:
                     return _loc1_;
                  }
                  §§goto(addr93);
               }
               this.amountLabel = _loc1_;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr93);
            }
         }
         _loc1_.id = "amountLabel";
         if(_loc3_)
         {
         }
         §§goto(addr66);
      }
      
      private function _DropDownAmountListItemRenderer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc2_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               addr65:
               §§push(§§pop().§§slot[1]);
               if(_loc2_ || _loc1_)
               {
                  addr74:
                  §§pop()[1] = new Binding(this,function():Array
                  {
                     var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                     return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
                  },null,"amountLabel.filters");
               }
               §§goto(addr83);
            }
            addr82:
            addr83:
            return §§pop();
            §§push(result);
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_)
         {
            §§push(0);
            if(!_loc3_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Array
               {
                  var _loc1_:* = [FilterUtils.createOutlineFilter(0,1.2,false,0.6)];
                  return _loc1_ == null || _loc1_ is Array || _loc1_ is Proxy ? _loc1_ : [_loc1_];
               },null,"categoryLabel.filters");
               if(_loc2_)
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§goto(addr65);
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr74);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get amountLabel() : LocaLabel
      {
         return this._1229015684amountLabel;
      }
      
      public function set amountLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1229015684amountLabel;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     addr64:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"amountLabel",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1229015684amountLabel = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         §§goto(addr64);
      }
      
      [Bindable(event="propertyChange")]
      public function get categoryLabel() : LocaLabel
      {
         return this._320749718categoryLabel;
      }
      
      public function set categoryLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._320749718categoryLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._320749718categoryLabel = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"categoryLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get labelGroup() : HGroup
      {
         return this._1671708693labelGroup;
      }
      
      public function set labelGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1671708693labelGroup;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1671708693labelGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"labelGroup",_loc2_,param1));
            }
         }
      }
   }
}

