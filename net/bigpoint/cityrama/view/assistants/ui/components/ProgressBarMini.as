package net.bigpoint.cityrama.view.assistants.ui.components
{
   import com.greensock.TweenMax;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.model.detailViews.vo.ProgressBarMiniVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class ProgressBarMini extends Group
   {
      private var _97299bar:HGroup;
      
      private var _334036562barTint:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      private var _data:ProgressBarMiniVo;
      
      private var _progress:Number;
      
      private var _intervalID:uint;
      
      private var _isDirty:Boolean;
      
      public function ProgressBarMini()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
            if(!(_loc1_ && Boolean(this)))
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_ || _loc2_)
                  {
                     this.height = 10;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr84);
            }
         }
         this.mxmlContent = [this._ProgressBarMini_HGroup1_c(),this._ProgressBarMini_HGroup2_i(),this._ProgressBarMini_HGroup3_i()];
         if(!_loc1_)
         {
            addr84:
            this.addEventListener("creationComplete",this.___ProgressBarMini_Group1_creationComplete);
            §§goto(addr89);
         }
         addr89:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = 0;
         if(_loc3_ || Boolean(_loc2_))
         {
            addr63:
            if(getStyle("tint") == null)
            {
               if(_loc4_)
               {
               }
               §§goto(addr71);
            }
            else
            {
               §§push(getStyle("tint") as uint);
            }
            _loc2_ = §§pop();
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr71);
         }
         §§push(53236);
         if(_loc3_ || Boolean(this))
         {
            _loc2_ = §§pop();
            if(!_loc4_)
            {
               §§goto(addr71);
            }
         }
         else
         {
            §§goto(addr63);
         }
         addr71:
         TweenMax.to(this.barTint,0,{"tint":_loc2_});
      }
      
      public function set data(param1:ProgressBarMiniVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._isDirty = true;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this._data = param1;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr64);
         }
         invalidateProperties();
         addr64:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._isDirty)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     this._isDirty = false;
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr86);
            }
            clearInterval(this._intervalID);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr84);
         }
         this._intervalID = setInterval(this.handleInterval,1000);
         if(!(_loc1_ && Boolean(this)))
         {
            addr84:
            this.handleInterval();
            §§goto(addr86);
         }
         addr86:
      }
      
      private function handleInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._data);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop().endTime);
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(0);
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop() != §§pop())
                     {
                        addr61:
                        if(_loc2_)
                        {
                           §§push(this._data);
                        }
                        §§push(this);
                        §§push(this._data.currentTime);
                        if(_loc2_ || _loc2_)
                        {
                           addr89:
                           §§push(this._data);
                           if(_loc2_)
                           {
                              addr92:
                              §§push(§§pop().startTime);
                              if(!_loc1_)
                              {
                                 §§push(§§pop() - §§pop());
                                 if(_loc1_ && _loc1_)
                                 {
                                 }
                                 addr97:
                                 §§pop()._progress = §§pop();
                                 if(_loc2_)
                                 {
                                    §§push(this._progress);
                                    if(_loc1_ && _loc1_)
                                    {
                                    }
                                    addr210:
                                    §§push(0);
                                 }
                                 §§goto(addr210);
                                 §§push(this._progress);
                              }
                              §§goto(addr97);
                              §§push(§§pop() / (§§pop() - this._data.startTime));
                           }
                           §§push(§§pop().endTime);
                           if(_loc1_)
                           {
                           }
                           §§goto(addr92);
                        }
                        §§goto(addr89);
                        §§push(this._data);
                     }
                     else
                     {
                        this._progress = 0;
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                     §§goto(addr245);
                  }
                  addr211:
                  if(§§pop() == §§pop())
                  {
                     if(_loc2_ || _loc1_)
                     {
                        this.bar.visible = false;
                        if(_loc1_)
                        {
                        }
                        addr238:
                     }
                     addr232:
                     this.barTint.visible = false;
                     if(_loc2_)
                     {
                        §§goto(addr238);
                     }
                     else
                     {
                        §§goto(addr245);
                     }
                  }
                  else
                  {
                     this.bar.visible = true;
                     if(_loc2_)
                     {
                        §§goto(addr245);
                     }
                  }
                  §§goto(addr245);
               }
               §§push(0);
               if(!_loc1_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(!§§pop());
                     if(!_loc1_)
                     {
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr142);
                     }
                     addr141:
                     addr142:
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           this._progress = 1 - this._progress;
                           if(_loc1_)
                           {
                           }
                           §§goto(addr97);
                        }
                        §§goto(addr232);
                     }
                     this.bar.percentWidth = 100 * this._progress;
                     if(!(_loc1_ && _loc2_))
                     {
                        this.barTint.percentWidth = 100 * this._progress;
                        if(_loc2_ || _loc1_)
                        {
                           §§goto(addr97);
                        }
                     }
                     addr245:
                     this.barTint.visible = true;
                     return;
                     §§push(§§pop());
                  }
                  §§pop();
                  if(!_loc1_)
                  {
                     §§push(this.revertProgress);
                     if(_loc2_)
                     {
                        §§goto(addr141);
                     }
                     §§goto(addr142);
                  }
                  §§goto(addr245);
               }
               §§goto(addr211);
            }
            §§push(this._data.currentTime);
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop() + 1000);
            }
            §§pop().currentTime = §§pop();
            if(_loc2_)
            {
               §§goto(addr61);
            }
         }
         clearInterval(this._intervalID);
         if(!(_loc1_ && _loc1_))
         {
            §§goto(addr97);
         }
         §§goto(addr232);
      }
      
      private function _ProgressBarMini_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
         }
         _loc1_.mxmlContent = [this._ProgressBarMini_BriskImageDynaLib1_c(),this._ProgressBarMini_BriskImageDynaLib2_c(),this._ProgressBarMini_BriskImageDynaLib3_c()];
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
         addr63:
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_barbase_left";
               if(_loc2_)
               {
                  _loc1_.width = 5;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.height = 10;
                     if(_loc3_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_barbase_middle";
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr63);
         }
         _loc1_.height = 10;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr63);
         }
         addr63:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_barbase_right";
               if(!_loc2_)
               {
                  _loc1_.width = 5;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr69:
                  _loc1_.document = this;
                  §§goto(addr72);
               }
            }
            _loc1_.height = 10;
            if(_loc3_)
            {
            }
            addr72:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr69);
            }
         }
         §§goto(addr69);
      }
      
      private function _ProgressBarMini_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.paddingLeft = 2;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.paddingRight = 2;
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.mxmlContent = [this._ProgressBarMini_BriskImageDynaLib4_c(),this._ProgressBarMini_BriskImageDynaLib5_c(),this._ProgressBarMini_BriskImageDynaLib6_c()];
                        if(_loc3_ && _loc3_)
                        {
                        }
                        addr109:
                        BindingManager.executeBindings(this,"bar",this.bar);
                     }
                     §§goto(addr115);
                  }
                  addr104:
                  this.bar = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr109);
                  }
                  §§goto(addr115);
               }
               _loc1_.id = "bar";
               if(_loc2_)
               {
               }
               addr115:
               return _loc1_;
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr109);
         }
         §§goto(addr104);
      }
      
      private function _ProgressBarMini_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_left";
               if(_loc3_)
               {
                  _loc1_.height = 4;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  addr64:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr64);
               }
            }
         }
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_middle";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr64);
            }
            §§goto(addr59);
         }
         _loc1_.height = 4;
         if(_loc3_)
         {
            addr59:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr64);
         }
         addr64:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_right";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.height = 4;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _ProgressBarMini_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.paddingLeft = 2;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.paddingRight = 2;
                     if(_loc3_)
                     {
                        _loc1_.blendMode = "overlay";
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr88:
                        if(!_loc1_.document)
                        {
                           if(!_loc2_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                     addr115:
                     BindingManager.executeBindings(this,"barTint",this.barTint);
                  }
                  addr110:
                  this.barTint = _loc1_;
                  if(_loc3_)
                  {
                     §§goto(addr115);
                  }
               }
               return _loc1_;
            }
            _loc1_.mxmlContent = [this._ProgressBarMini_BriskImageDynaLib7_c(),this._ProgressBarMini_BriskImageDynaLib8_c(),this._ProgressBarMini_BriskImageDynaLib9_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr110);
         }
         _loc1_.id = "barTint";
         if(!_loc2_)
         {
            §§goto(addr88);
         }
         §§goto(addr110);
      }
      
      private function _ProgressBarMini_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_left";
               if(_loc2_)
               {
                  _loc1_.height = 4;
                  if(!(_loc3_ && _loc3_))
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
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr79);
         }
         _loc1_.dynaBmpSourceName = "ui_assistent_bar_middle";
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 4;
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr79);
                     }
                  }
               }
            }
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ProgressBarMini_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_buffs_buffAssets";
            if(_loc3_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_right";
               if(_loc3_)
               {
               }
            }
            §§goto(addr59);
         }
         _loc1_.height = 4;
         if(!_loc2_)
         {
            addr59:
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  addr69:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      public function ___ProgressBarMini_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bar() : HGroup
      {
         return this._97299bar;
      }
      
      public function set bar(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._97299bar;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._97299bar = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get barTint() : HGroup
      {
         return this._334036562barTint;
      }
      
      public function set barTint(param1:HGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._334036562barTint;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._334036562barTint = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barTint",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

