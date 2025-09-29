package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.view.common.components.vo.TimerDisplayComponentVo;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class TimerDisplayComponent extends Group
   {
      private var _1596012341infiniteGroup:VGroup;
      
      private var _1591914176infiniteLabel:LocaLabel;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:TimerDisplayComponentVo;
      
      private var _isDirty:Boolean;
      
      public function TimerDisplayComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
               }
            }
            this.mxmlContent = [this._TimerDisplayComponent_HGroup1_c()];
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc3_)
            {
               §§push(this._data);
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc3_))
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._isDirty);
                              if(_loc3_)
                              {
                              }
                           }
                           addr121:
                           this.infiniteLabel.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.hip"),String("rcl.miniLayer.hip.equip.infinite"));
                           if(_loc2_)
                           {
                           }
                           addr196:
                           this.progressBar.progress = this._data.progress;
                           return;
                           addr192:
                           addr194:
                        }
                        addr138:
                        if(!§§pop())
                        {
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(this.progressBar);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(this._data);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§pop().barColours = §§pop().barColours;
                                    if(_loc3_)
                                    {
                                       addr175:
                                       §§push(this.progressBar);
                                       if(!(_loc2_ && _loc3_))
                                       {
                                          §§push(this._data);
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr196);
                                       }
                                    }
                                 }
                                 §§pop().label = §§pop().label;
                                 if(!_loc2_)
                                 {
                                    §§goto(addr192);
                                 }
                              }
                              §§goto(addr194);
                           }
                        }
                        §§goto(addr196);
                     }
                     addr61:
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr121);
                  }
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr138);
               }
               addr137:
               §§goto(addr138);
               §§push(§§pop().isInfinite);
            }
            this._isDirty = false;
            if(_loc3_)
            {
               §§push(this.progressBar);
               if(_loc3_)
               {
                  §§push(this.progressBar);
                  §§push(this._data.isInfinite);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(!§§pop());
                  }
                  var _loc1_:*;
                  §§pop().visible = _loc1_ = §§pop();
                  §§pop().includeInLayout = _loc1_;
                  if(!_loc2_)
                  {
                     this.infiniteGroup.visible = _loc1_ = this._data.isInfinite;
                     this.infiniteGroup.includeInLayout = _loc1_;
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr121);
                     }
                  }
               }
               §§goto(addr121);
            }
            §§goto(addr175);
         }
         §§goto(addr137);
         §§push(this._data);
      }
      
      public function setData(param1:TimerDisplayComponentVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._data = param1;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  addr51:
                  invalidateProperties();
               }
            }
            §§goto(addr53);
         }
         this._isDirty = true;
         if(!_loc2_)
         {
            §§goto(addr51);
         }
         addr53:
      }
      
      private function _TimerDisplayComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.width = 160;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               _loc1_.mxmlContent = [this._TimerDisplayComponent_BriskImageDynaLib1_c(),this._TimerDisplayComponent_ProgressBarComponent1_i(),this._TimerDisplayComponent_VGroup1_i()];
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr83);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr83:
         return _loc1_;
      }
      
      private function _TimerDisplayComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "timer_clock";
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr54);
         }
         _loc1_.width = 25;
         if(_loc3_)
         {
            §§goto(addr54);
         }
         addr54:
         _loc1_.height = 25;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _TimerDisplayComponent_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.progress = 0.5;
            if(!_loc2_)
            {
               _loc1_.id = "progressBar";
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr80);
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            this.progressBar = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"progressBar",this.progressBar);
         addr80:
         return _loc1_;
      }
      
      private function _TimerDisplayComponent_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "left";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr122:
                  BindingManager.executeBindings(this,"infiniteGroup",this.infiniteGroup);
                  §§goto(addr128);
               }
               addr76:
               _loc1_.mxmlContent = [this._TimerDisplayComponent_Group2_c(),this._TimerDisplayComponent_LocaLabel1_i()];
               if(_loc2_)
               {
                  _loc1_.id = "infiniteGroup";
                  if(_loc2_)
                  {
                     addr90:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc2_))
                        {
                           addr107:
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr128:
                  return _loc1_;
               }
               this.infiniteGroup = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr122);
            }
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            addr66:
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(_loc2_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr76);
         }
         _loc1_.visible = false;
         if(_loc2_)
         {
            §§goto(addr66);
         }
         §§goto(addr107);
      }
      
      private function _TimerDisplayComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 3;
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _TimerDisplayComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "blueHighlight";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_)
               {
                  _loc1_.id = "infiniteLabel";
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               addr64:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr69:
                  this.infiniteLabel = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"infiniteLabel",this.infiniteLabel);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr64);
            }
         }
         §§goto(addr69);
      }
      
      [Bindable(event="propertyChange")]
      public function get infiniteGroup() : VGroup
      {
         return this._1596012341infiniteGroup;
      }
      
      public function set infiniteGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1596012341infiniteGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1596012341infiniteGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infiniteGroup",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infiniteLabel() : LocaLabel
      {
         return this._1591914176infiniteLabel;
      }
      
      public function set infiniteLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1591914176infiniteLabel;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infiniteLabel",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1591914176infiniteLabel = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1131509414progressBar;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1131509414progressBar = param1;
                  if(_loc4_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
         addr62:
      }
   }
}

