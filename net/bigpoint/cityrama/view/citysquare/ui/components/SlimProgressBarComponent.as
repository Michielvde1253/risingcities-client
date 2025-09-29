package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import com.greensock.TweenMax;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class SlimProgressBarComponent extends Group
   {
      private var _97299bar:HGroup;
      
      private var _1396262968barEnd:BriskImageDynaLib;
      
      private var _334036562barTint:HGroup;
      
      private var _1058183138movingTrophy:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public var revertProgress:Boolean;
      
      public var showTrophy:Boolean = false;
      
      private var _progress:Number;
      
      private var _progressDirty:Boolean;
      
      private var _tint:uint = 0;
      
      public function SlimProgressBarComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr75:
               this.addEventListener("creationComplete",this.___SlimProgressBarComponent_Group1_creationComplete);
            }
            §§goto(addr80);
         }
         this.percentHeight = 100;
         if(_loc1_)
         {
            this.mxmlContent = [this._SlimProgressBarComponent_HGroup1_c(),this._SlimProgressBarComponent_HGroup2_i(),this._SlimProgressBarComponent_HGroup3_i(),this._SlimProgressBarComponent_BriskImageDynaLib10_i()];
            if(_loc1_)
            {
               §§goto(addr75);
            }
         }
         addr80:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(this._tint == 0)
            {
               if(_loc3_)
               {
               }
               §§goto(addr87);
            }
            §§goto(addr78);
         }
         if(getStyle("tint") == null)
         {
            if(_loc3_ || Boolean(this))
            {
               this._tint = 53236;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr78);
         }
         else
         {
            this._tint = getStyle("tint") as uint;
            if(_loc3_ || Boolean(param1))
            {
               addr78:
               TweenMax.to(this.barTint,0,{"tint":this._tint});
               §§goto(addr87);
            }
         }
         addr87:
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.commitProperties();
            if(_loc2_ || _loc3_)
            {
               this.movingTrophy.includeInLayout = this.movingTrophy.visible = this.showTrophy;
               if(_loc2_ || Boolean(this))
               {
               }
               addr48:
               this._progressDirty = false;
               if(_loc3_)
               {
               }
               §§goto(addr102);
            }
            §§goto(addr60);
         }
         if(this._progressDirty)
         {
            if(_loc2_)
            {
               §§goto(addr48);
            }
            addr60:
            this.bar.percentWidth = 100 * this._progress;
            if(!_loc3_)
            {
               this.barTint.percentWidth = 100 * this._progress;
               if(_loc2_)
               {
               }
               §§goto(addr108);
            }
            if(this.progress == 0)
            {
               if(_loc2_)
               {
                  this.bar.visible = false;
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr102);
                  }
               }
               §§goto(addr108);
            }
            else
            {
               this.bar.visible = true;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr120);
               }
            }
            addr102:
            this.barTint.visible = false;
            if(!_loc2_)
            {
               addr120:
               this.barTint.visible = true;
            }
            else
            {
               addr108:
            }
            return;
         }
         §§goto(addr48);
      }
      
      public function get progress() : Number
      {
         return this._progress;
      }
      
      public function set progress(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(param1);
            if(!_loc2_)
            {
               if(§§pop() != this.progress)
               {
                  if(!_loc2_)
                  {
                     this._progress = param1;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this._progressDirty = true;
                        addr92:
                        if(_loc3_)
                        {
                           §§push(this._progress);
                        }
                        this._progress = 1 - this._progress;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     addr72:
                     §§push(this.revertProgress);
                     if(!(_loc2_ && _loc2_))
                     {
                        addr88:
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr92);
                        }
                     }
                  }
               }
               §§goto(addr107);
            }
            §§push(§§pop() == 0);
            if(_loc3_ || _loc3_)
            {
               §§push(!§§pop());
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr72);
                        }
                     }
                     §§goto(addr88);
                  }
               }
            }
            §§goto(addr72);
         }
         invalidateProperties();
         addr107:
      }
      
      public function set tint(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._tint = param1;
            if(_loc3_)
            {
               TweenMax.to(this.barTint,0,{"tint":this._tint});
            }
         }
      }
      
      private function setNewTrophyPadding() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this.showTrophy)
            {
               if(_loc1_ || _loc2_)
               {
                  this.movingTrophy.left = this.getNewTrophyPadding();
               }
            }
         }
      }
      
      private function getNewTrophyPadding() : Number
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = NaN;
         if(_loc2_ || _loc2_)
         {
            §§push(this.barEnd);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop().width == 0);
               if(!_loc3_)
               {
                  §§push(!§§pop());
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§pop();
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(this.movingTrophy.width == 0);
                              if(_loc3_ && _loc2_)
                              {
                              }
                           }
                           §§goto(addr117);
                        }
                     }
                  }
                  §§push(!§§pop());
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.barEnd);
                  }
               }
               §§goto(addr117);
            }
            §§push(§§pop().x + (this.barEnd.width - this.movingTrophy.width / 2));
            if(_loc2_)
            {
               _loc1_ = §§pop();
               if(!(_loc2_ || Boolean(this)))
               {
                  addr117:
                  return 0;
               }
            }
            §§goto(addr116);
         }
         addr116:
         _loc1_;
         return §§pop();
      }
      
      private function _SlimProgressBarComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._SlimProgressBarComponent_BriskImageDynaLib1_c(),this._SlimProgressBarComponent_BriskImageDynaLib2_c(),this._SlimProgressBarComponent_BriskImageDynaLib3_c()];
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_barbase_left";
               if(_loc3_)
               {
               }
               §§goto(addr47);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr47);
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_barbase_middle";
               if(_loc2_ || _loc2_)
               {
               }
            }
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr86);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr86);
         }
         _loc1_.document = this;
         addr86:
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.dynaBmpSourceName = "ui_assistent_barbase_right";
         if(!_loc3_)
         {
            addr41:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr46:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr46);
      }
      
      private function _SlimProgressBarComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.paddingLeft = 2;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               _loc1_.paddingRight = 2;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._SlimProgressBarComponent_BriskImageDynaLib4_c(),this._SlimProgressBarComponent_BriskImageDynaLib5_c(),this._SlimProgressBarComponent_BriskImageDynaLib6_i()];
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.id = "bar";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr125);
                  }
               }
               §§goto(addr104);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  addr104:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr114:
                     this.bar = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr125);
               }
            }
            §§goto(addr114);
         }
         BindingManager.executeBindings(this,"bar",this.bar);
         addr125:
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_left";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(this))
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
      
      private function _SlimProgressBarComponent_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.dynaBmpSourceName = "ui_assistent_bar_middle";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            §§goto(addr85);
         }
         _loc1_.addEventListener("sizeChanged",this.___SlimProgressBarComponent_BriskImageDynaLib5_sizeChanged);
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr85);
         }
         addr85:
         _loc1_.document = this;
         return _loc1_;
      }
      
      public function ___SlimProgressBarComponent_BriskImageDynaLib5_sizeChanged(param1:BriskImageDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.setNewTrophyPadding();
         }
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_right";
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            §§goto(addr68);
         }
         _loc1_.id = "barEnd";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr73);
            }
            addr68:
            this.barEnd = _loc1_;
            if(!_loc3_)
            {
               addr73:
               BindingManager.executeBindings(this,"barEnd",this.barEnd);
            }
            §§goto(addr79);
         }
         addr79:
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_HGroup3_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.verticalCenter = 0;
         if(_loc2_)
         {
            _loc1_.paddingLeft = 2;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr44:
               _loc1_.paddingRight = 2;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.blendMode = "overlay";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr71:
                     _loc1_.mxmlContent = [this._SlimProgressBarComponent_BriskImageDynaLib7_c(),this._SlimProgressBarComponent_BriskImageDynaLib8_c(),this._SlimProgressBarComponent_BriskImageDynaLib9_c()];
                     if(!_loc3_)
                     {
                        _loc1_.id = "barTint";
                        if(_loc2_)
                        {
                        }
                        addr104:
                        _loc1_.document = this;
                        if(!_loc3_)
                        {
                           addr109:
                           this.barTint = _loc1_;
                           if(_loc2_)
                           {
                              addr114:
                              BindingManager.executeBindings(this,"barTint",this.barTint);
                           }
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           §§goto(addr104);
                        }
                     }
                     §§goto(addr109);
                  }
               }
               return _loc1_;
            }
            §§goto(addr114);
         }
         §§goto(addr71);
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_left";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_middle";
               if(_loc3_ && Boolean(this))
               {
               }
               addr73:
               _loc1_.document = this;
               §§goto(addr76);
            }
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr76:
            return _loc1_;
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr73);
               }
            }
         }
         §§goto(addr73);
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_assistent_bar_right";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _SlimProgressBarComponent_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "icon_trophy_mini";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.visible = false;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.includeInLayout = false;
                     if(_loc3_)
                     {
                     }
                  }
                  addr100:
                  BindingManager.executeBindings(this,"movingTrophy",this.movingTrophy);
                  §§goto(addr106);
               }
               _loc1_.addEventListener("updateComplete",this.__movingTrophy_updateComplete);
               if(_loc3_ && _loc3_)
               {
               }
               addr106:
               return _loc1_;
            }
            _loc1_.id = "movingTrophy";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            addr95:
            this.movingTrophy = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr95);
         }
         §§goto(addr100);
      }
      
      public function __movingTrophy_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.setNewTrophyPadding();
         }
      }
      
      public function ___SlimProgressBarComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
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
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._97299bar = param1;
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
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bar",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get barEnd() : BriskImageDynaLib
      {
         return this._1396262968barEnd;
      }
      
      public function set barEnd(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1396262968barEnd;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1396262968barEnd = param1;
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
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barEnd",_loc2_,param1));
         addr63:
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._334036562barTint = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barTint",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get movingTrophy() : BriskImageDynaLib
      {
         return this._1058183138movingTrophy;
      }
      
      public function set movingTrophy(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1058183138movingTrophy;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1058183138movingTrophy = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr70:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"movingTrophy",_loc2_,param1));
               }
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
   }
}

