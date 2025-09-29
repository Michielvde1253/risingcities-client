package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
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
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.InfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class InfoLayerShopComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _InfoLayerShopComponent_LocaLabel1:LocaLabel;
      
      public var _InfoLayerShopComponent_LocaLabel3:LocaLabel;
      
      private var _1223098708shopMaxStockLabel:LocaLabel;
      
      private var _1523473236shopRadiusLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:InfoLayerConfigPlayfieldItemVo;
      
      private var _dataDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function InfoLayerShopComponent()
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
            if(!(_loc4_ && _loc2_))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  addr173:
                  §§push(§§newactivation());
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr250:
                  this.percentWidth = 100;
                  if(!_loc4_)
                  {
                     addr255:
                     this.mxmlContent = [this._InfoLayerShopComponent_VGroup1_c()];
                     if(_loc3_ || _loc3_)
                     {
                        addr268:
                        i = 0;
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
                        loop2:
                        while(true)
                        {
                           §§push(§§newactivation());
                           while(§§pop() < §§pop().§§slot[1].length)
                           {
                              Binding(bindings[i]).execute();
                              if(_loc4_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!_loc4_)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 if(!_loc4_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(!_loc3_)
                                    {
                                       continue loop2;
                                    }
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc4_ && _loc3_))
                                 {
                                    §§pop().§§slot[4] = §§pop();
                                    if(!(_loc3_ || Boolean(this)))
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
               addr190:
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return InfoLayerShopComponent[param1];
               },bindings,watchers);
               if(_loc3_ || _loc3_)
               {
                  addr206:
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(_loc3_ || _loc1_)
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr250);
               }
               §§goto(addr255);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(!(_loc4_ && _loc1_))
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ && Boolean(this))
                     {
                     }
                     §§goto(addr255);
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!_loc4_)
                  {
                     super();
                     if(_loc4_)
                     {
                     }
                     addr88:
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[1] = this._InfoLayerShopComponent_bindingsSetup();
                        if(_loc3_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ || _loc2_)
                           {
                              §§pop().§§slot[2] = [];
                              if(_loc3_)
                              {
                              }
                              §§goto(addr206);
                           }
                        }
                        §§goto(addr255);
                     }
                     §§goto(addr268);
                  }
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                     §§goto(addr88);
                  }
                  §§goto(addr190);
               }
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§pop().§§slot[3] = this;
                  if(_loc3_ || _loc1_)
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                        §§goto(addr268);
                     }
                     §§goto(addr190);
                  }
                  §§goto(addr255);
               }
               §§goto(addr268);
            }
            §§push(§§newactivation());
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr268);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_components_InfoLayerShopComponentWatcherSetupUtil");
         if(_loc3_ || _loc2_)
         {
            §§push(§§newactivation());
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr173);
            }
            §§goto(addr268);
         }
         §§goto(addr173);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && InfoLayerShopComponent))
         {
            InfoLayerShopComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr50);
         }
         addr50:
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
      
      public function set data(param1:InfoLayerConfigPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr28);
         }
         this._dataDirty = true;
         addr28:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(this)))
            {
               if(this._dataDirty)
               {
                  if(_loc3_ || _loc1_)
                  {
                     this._dataDirty = false;
                     if(_loc2_)
                     {
                     }
                     addr111:
                     this.shopMaxStockLabel.text = this._data.shopMaxStock.toString();
                  }
                  §§push(this);
                  §§push(this);
                  §§push(this._data.shopRadius == null);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().visible = §§pop().includeInLayout = §§pop();
                  if(_loc3_ || _loc3_)
                  {
                     if(this._data.shopRadius)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr111);
               }
            }
            this.shopRadiusLabel.text = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.shopradius.dimensiondivider",[this._data.shopRadius.width,this._data.shopRadius.height]);
            if(_loc3_)
            {
               §§goto(addr111);
            }
         }
      }
      
      private function _InfoLayerShopComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._InfoLayerShopComponent_HGroup1_c(),this._InfoLayerShopComponent_HGroup2_c()];
                  if(!(_loc2_ && _loc2_))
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
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || _loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._InfoLayerShopComponent_LocaLabel1_i(),this._InfoLayerShopComponent_LocaLabel2_i(),this._InfoLayerShopComponent_Group2_c()];
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc2_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.id = "_InfoLayerShopComponent_LocaLabel1";
                     if(_loc3_)
                     {
                     }
                     addr79:
                     BindingManager.executeBindings(this,"_InfoLayerShopComponent_LocaLabel1",this._InfoLayerShopComponent_LocaLabel1);
                     §§goto(addr85);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr85:
                        return _loc1_;
                     }
                     §§goto(addr79);
                  }
               }
            }
         }
         this._InfoLayerShopComponent_LocaLabel1 = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr79);
      }
      
      private function _InfoLayerShopComponent_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "infoLabel";
               if(_loc2_)
               {
                  _loc1_.id = "shopMaxStockLabel";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr89);
                     }
                  }
               }
            }
            §§goto(addr83);
         }
         this.shopMaxStockLabel = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr83:
            BindingManager.executeBindings(this,"shopMaxStockLabel",this.shopMaxStockLabel);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 28;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.height = 36;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._InfoLayerShopComponent_BriskImageDynaLib1_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         addr73:
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
               addr58:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "shopstock";
            if(_loc3_)
            {
            }
            addr66:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _InfoLayerShopComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._InfoLayerShopComponent_LocaLabel3_i(),this._InfoLayerShopComponent_LocaLabel4_i(),this._InfoLayerShopComponent_Group3_c()];
            if(_loc3_ || _loc3_)
            {
               §§goto(addr70);
            }
            §§goto(addr80);
         }
         addr70:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr80:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(!_loc2_)
            {
               _loc1_.styleName = "infoLabelLeft";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr52);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               §§goto(addr52);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr52:
               _loc1_.id = "_InfoLayerShopComponent_LocaLabel3";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr89);
            }
            addr89:
            BindingManager.executeBindings(this,"_InfoLayerShopComponent_LocaLabel3",this._InfoLayerShopComponent_LocaLabel3);
            return _loc1_;
         }
         this._InfoLayerShopComponent_LocaLabel3 = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr52);
      }
      
      private function _InfoLayerShopComponent_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || _loc2_)
            {
               _loc1_.styleName = "infoLabel";
               if(!_loc3_)
               {
                  _loc1_.id = "shopRadiusLabel";
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr68:
               this.shopRadiusLabel = _loc1_;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr84);
            }
            BindingManager.executeBindings(this,"shopRadiusLabel",this.shopRadiusLabel);
            addr84:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         §§goto(addr68);
      }
      
      private function _InfoLayerShopComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 28;
            if(_loc3_)
            {
               _loc1_.height = 36;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            _loc1_.mxmlContent = [this._InfoLayerShopComponent_BriskImageDynaLib2_c()];
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc3_)
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     addr78:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "shopradius";
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _InfoLayerShopComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.shopmaxstock.label");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"_InfoLayerShopComponent_LocaLabel1.text");
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(§§newactivation());
                           if(_loc2_)
                           {
                           }
                           addr89:
                           return §§pop().§§slot[1];
                           addr88:
                        }
                     }
                     addr80:
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.shopradius.label");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"_InfoLayerShopComponent_LocaLabel3.text");
                  }
                  addr79:
                  §§goto(addr80);
                  §§push(1);
               }
            }
            §§goto(addr88);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         §§goto(addr89);
      }
      
      [Bindable(event="propertyChange")]
      public function get shopMaxStockLabel() : LocaLabel
      {
         return this._1223098708shopMaxStockLabel;
      }
      
      public function set shopMaxStockLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1223098708shopMaxStockLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1223098708shopMaxStockLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopMaxStockLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get shopRadiusLabel() : LocaLabel
      {
         return this._1523473236shopRadiusLabel;
      }
      
      public function set shopRadiusLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1523473236shopRadiusLabel;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1523473236shopRadiusLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"shopRadiusLabel",_loc2_,param1));
               }
            }
         }
      }
   }
}

