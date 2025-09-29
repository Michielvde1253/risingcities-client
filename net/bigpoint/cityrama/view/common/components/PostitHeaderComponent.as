package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.VGroup;
   
   public class PostitHeaderComponent extends VGroup
   {
      private var _3321844line:BriskImageDynaLib;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _2094719709forcedstyleName:String = null;
      
      private var _dirty:Boolean = false;
      
      public function PostitHeaderComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.horizontalAlign = "center";
                  if(_loc1_ || _loc1_)
                  {
                     this.verticalAlign = "middle";
                     if(!_loc2_)
                     {
                        this.gap = 0;
                        if(_loc1_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr84);
            }
            this.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         this.mxmlContent = [this._PostitHeaderComponent_LocaLabel1_i(),this._PostitHeaderComponent_BriskImageDynaLib1_i()];
         addr84:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(param1);
            if(_loc2_ || Boolean(param1))
            {
               §§goto(addr106);
            }
            if(§§pop())
            {
               if(_loc2_)
               {
               }
               addr106:
               if(§§pop() != null)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     this._dirty = true;
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(this.textLabel);
                        if(!_loc3_)
                        {
                           §§push(param1);
                           if(!(_loc3_ && _loc2_))
                           {
                              §§pop().text = §§pop();
                              if(_loc3_)
                              {
                              }
                              addr93:
                              §§push(this.textLabel);
                              if(_loc2_)
                              {
                                 if(§§pop().styleName != "postitHeaderSmall")
                                 {
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              §§pop().styleName = "postitHeaderSmall";
                           }
                           addr84:
                           §§pop().styleName = §§pop();
                           if(!_loc3_)
                           {
                              addr88:
                              if(param1.length > 17)
                              {
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr93);
                        }
                        addr75:
                        §§goto(addr84);
                        §§push(this.forcedstyleName);
                     }
                     §§push(this.forcedstyleName);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr88);
                  }
                  §§goto(addr93);
                  §§push(this.textLabel);
               }
               return;
            }
            §§goto(addr88);
         }
         §§push(this.textLabel);
         if(_loc2_)
         {
            §§goto(addr75);
         }
         §§goto(addr93);
      }
      
      private function _PostitHeaderComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.styleName = "postitHeader";
            if(_loc3_)
            {
               _loc1_.maxHeight = 30;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr59);
            }
            _loc1_.id = "textLabel";
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            addr59:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            this.textLabel = _loc1_;
            if(!_loc2_)
            {
               BindingManager.executeBindings(this,"textLabel",this.textLabel);
            }
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _PostitHeaderComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "head_line";
               if(!_loc2_)
               {
                  _loc1_.id = "line";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr75);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr69);
               }
               §§goto(addr64);
            }
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr64:
            this.line = _loc1_;
            if(_loc3_)
            {
               addr69:
               BindingManager.executeBindings(this,"line",this.line);
            }
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3321844line;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._3321844line = param1;
                  if(_loc4_)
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1055687225textLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1055687225textLabel = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get forcedstyleName() : String
      {
         return this._2094719709forcedstyleName;
      }
      
      public function set forcedstyleName(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2094719709forcedstyleName;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2094719709forcedstyleName = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"forcedstyleName",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

