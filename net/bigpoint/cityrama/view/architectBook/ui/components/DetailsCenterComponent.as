package net.bigpoint.cityrama.view.architectBook.ui.components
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
   import net.bigpoint.cityrama.model.architecturalBook.vo.CenterItemDataVo;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class DetailsCenterComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1161660680centerItem:LargeDetailComponent;
      
      private var _66047092scrollLeft:DynamicImageButton;
      
      private var _2053120847scrollRight:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CenterItemDataVo;
      
      private var _dataIsDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function DetailsCenterComponent()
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
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               addr71:
               if(_loc4_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(null);
                  }
               }
               this.mx_internal::_watchers = [];
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_bindingsByDestination = {};
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsBeginWithWord = {};
                     if(_loc4_)
                     {
                        super();
                        if(!_loc3_)
                        {
                           mx_internal::_document = this;
                           if(_loc4_)
                           {
                              addr104:
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                              }
                              addr164:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_architectBook_ui_components_DetailsCenterComponentWatcherSetupUtil");
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    addr179:
                                    §§pop().§§slot[5]["init"](null);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr263:
                                 §§pop().§§slot[4] = 0;
                              }
                           }
                           addr266:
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
                                       if(_loc4_ || Boolean(this))
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc4_)
                                             {
                                                §§push(§§newactivation());
                                                if(!_loc3_)
                                                {
                                                   §§pop().§§slot[4] = §§pop();
                                                   if(!(_loc4_ || Boolean(this)))
                                                   {
                                                      break;
                                                   }
                                                   continue loop0;
                                                }
                                                continue;
                                             }
                                          }
                                          continue loop2;
                                       }
                                       continue loop1;
                                    }
                                    return;
                                 }
                              }
                           }
                        }
                     }
                     addr161:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr164);
                     }
                     §§goto(addr179);
                  }
                  addr191:
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return DetailsCenterComponent[param1];
                  },bindings,watchers);
                  addr229:
                  if(!(_loc3_ && Boolean(this)))
                  {
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr246:
                     this.width = 270;
                     if(_loc4_)
                     {
                        addr251:
                        this.mxmlContent = [this._DetailsCenterComponent_HGroup1_c(),this._DetailsCenterComponent_VGroup1_c(),this._DetailsCenterComponent_VGroup2_c()];
                        if(_loc4_)
                        {
                        }
                        §§goto(addr266);
                     }
                     §§goto(addr263);
                     §§push(§§newactivation());
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(!_loc3_)
                  {
                     §§goto(addr246);
                  }
                  §§goto(addr251);
               }
               addr113:
               §§push(§§newactivation());
               if(_loc4_ || _loc1_)
               {
                  §§pop().§§slot[2] = [];
                  if(_loc4_ || _loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     §§goto(addr263);
                  }
                  §§goto(addr251);
               }
               §§pop().§§slot[3] = this;
               if(!(_loc3_ && _loc1_))
               {
                  if(_watcherSetupUtil == null)
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr161);
                     }
                     §§goto(addr229);
                  }
                  §§goto(addr191);
               }
               §§goto(addr251);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr71);
               }
               §§goto(addr251);
            }
            §§goto(addr104);
         }
         §§pop().§§slot[1] = this._DetailsCenterComponent_bindingsSetup();
         if(_loc4_)
         {
            §§goto(addr113);
         }
         §§goto(addr246);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            DetailsCenterComponent._watcherSetupUtil = param1;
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
            }
            §§goto(addr38);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               addr38:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      public function set data(param1:CenterItemDataVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(this.centerItem);
                  if(_loc2_)
                  {
                     §§pop().buttonInfos = param1;
                     if(_loc3_)
                     {
                     }
                  }
                  addr50:
                  §§pop().data = param1.blueprintVO;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  this._dataIsDirty = true;
                  if(_loc2_ || Boolean(param1))
                  {
                     addr87:
                     invalidateProperties();
                  }
               }
               §§goto(addr50);
               §§push(this.centerItem);
            }
            return;
         }
         this._data = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr50);
         }
         §§goto(addr87);
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc1_)
                  {
                  }
                  addr42:
                  this.setToolTip();
               }
            }
            this._dataIsDirty = false;
            if(_loc2_)
            {
               §§goto(addr42);
            }
         }
      }
      
      private function handleRight() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            dispatchEvent(new Event("right",true));
         }
      }
      
      private function handleLeft() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            dispatchEvent(new Event("left",true));
         }
      }
      
      private function setToolTip() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:* = null;
         if(!_loc4_)
         {
            §§push(LocaUtils);
            §§push("rcl.playfielditems.name");
            §§push("rcl.playfielditems.name.");
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.blueprintVO.configObj.localeId);
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(!_loc4_)
            {
               §§push(§§pop());
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  _loc1_ = §§pop();
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this._data.blueprintVO.locked)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.overview.locked",[this._data.blueprintVO.unlockLvl]));
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(this.centerItem);
                     }
                     addr141:
                     §§pop().backgroundPrint.toolTip = _loc1_;
                     addr142:
                     return;
                     addr139:
                     addr140:
                  }
                  addr90:
                  §§push(this.centerItem);
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§push(§§pop().backgroundPrint);
                     if(_loc3_ || _loc3_)
                     {
                        §§push(_loc1_);
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop() + ": ");
                           if(!_loc4_)
                           {
                              §§push(§§pop() + _loc2_);
                           }
                           §§pop().toolTip = §§pop();
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr142);
                     }
                     §§goto(addr141);
                  }
                  else
                  {
                     §§goto(addr139);
                  }
               }
               addr87:
               _loc2_ = §§pop();
               if(!_loc4_)
               {
                  §§goto(addr90);
               }
               §§goto(addr141);
            }
            §§goto(addr87);
            §§push(§§pop());
         }
         §§goto(addr141);
      }
      
      private function _DetailsCenterComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  addr75:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        addr85:
                        _loc1_.document = this;
                     }
                  }
                  §§goto(addr88);
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
            }
            addr88:
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._DetailsCenterComponent_LargeDetailComponent1_i()];
         if(_loc2_ || _loc2_)
         {
            §§goto(addr75);
         }
         §§goto(addr85);
      }
      
      private function _DetailsCenterComponent_LargeDetailComponent1_i() : LargeDetailComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LargeDetailComponent = new LargeDetailComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "centerItem";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
            this.centerItem = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"centerItem",this.centerItem);
         addr79:
         return _loc1_;
      }
      
      private function _DetailsCenterComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ && _loc3_)
            {
            }
            addr79:
            _loc1_.mxmlContent = [this._DetailsCenterComponent_DynamicImageButton1_i(),this._DetailsCenterComponent_Group2_c()];
            if(!_loc2_)
            {
               addr88:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr96);
            }
            §§goto(addr93);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || _loc3_)
            {
               _loc1_.width = 41;
               if(_loc3_)
               {
                  _loc1_.left = -2;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr93:
               _loc1_.document = this;
               addr96:
               return _loc1_;
            }
            §§goto(addr79);
         }
         §§goto(addr88);
      }
      
      private function _DetailsCenterComponent_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "listLeft";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.addEventListener("click",this.__scrollLeft_click);
               if(_loc2_ || Boolean(this))
               {
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr90:
               this.scrollLeft = _loc1_;
               if(!_loc3_)
               {
                  addr95:
                  BindingManager.executeBindings(this,"scrollLeft",this.scrollLeft);
               }
               return _loc1_;
            }
            §§goto(addr95);
         }
         _loc1_.id = "scrollLeft";
         if(_loc2_ || _loc3_)
         {
         }
         §§goto(addr63);
      }
      
      public function __scrollLeft_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleLeft();
         }
      }
      
      private function _DetailsCenterComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 40;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _DetailsCenterComponent_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.right = -1.5;
               if(_loc3_)
               {
               }
               §§goto(addr91);
            }
            _loc1_.width = 41;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.mxmlContent = [this._DetailsCenterComponent_DynamicImageButton2_i(),this._DetailsCenterComponent_Group3_c()];
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr91);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr91);
         }
         _loc1_.document = this;
         addr91:
         return _loc1_;
      }
      
      private function _DetailsCenterComponent_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "listRight";
            if(!_loc2_)
            {
               _loc1_.addEventListener("click",this.__scrollRight_click);
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "scrollRight";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr76:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
         }
         addr81:
         this.scrollRight = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            BindingManager.executeBindings(this,"scrollRight",this.scrollRight);
         }
         return _loc1_;
      }
      
      public function __scrollRight_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleRight();
         }
      }
      
      private function _DetailsCenterComponent_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 40;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _DetailsCenterComponent_bindingsSetup() : Array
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
               if(_loc2_ || Boolean(this))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     addr84:
                     §§push(0);
                     if(_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipLeftScroll");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"scrollLeft.toolTip");
                        if(_loc3_)
                        {
                        }
                        addr91:
                        §§push(§§newactivation());
                     }
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipRightScroll");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"scrollRight.toolTip");
                     §§goto(addr91);
                  }
                  addr83:
                  §§goto(addr84);
                  §§push(1);
               }
            }
            §§push(§§newactivation());
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().§§slot[1]);
               if(!(_loc3_ && _loc1_))
               {
                  §§goto(addr83);
               }
               §§goto(addr93);
            }
         }
         addr93:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get centerItem() : LargeDetailComponent
      {
         return this._1161660680centerItem;
      }
      
      public function set centerItem(param1:LargeDetailComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1161660680centerItem;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1161660680centerItem = param1;
                  if(_loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"centerItem",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr60);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeft() : DynamicImageButton
      {
         return this._66047092scrollLeft;
      }
      
      public function set scrollLeft(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._66047092scrollLeft;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._66047092scrollLeft = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeft",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRight() : DynamicImageButton
      {
         return this._2053120847scrollRight;
      }
      
      public function set scrollRight(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2053120847scrollRight;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2053120847scrollRight = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRight",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

