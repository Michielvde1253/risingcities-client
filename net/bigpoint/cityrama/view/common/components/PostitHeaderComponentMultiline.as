package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.VGroup;
   
   public class PostitHeaderComponentMultiline extends VGroup
   {
      private var _3321844line:BriskImageDynaLib;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function PostitHeaderComponentMultiline()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
                  this.horizontalAlign = "center";
                  if(!(_loc1_ && _loc2_))
                  {
                     this.verticalAlign = "middle";
                     if(_loc1_)
                     {
                     }
                  }
                  addr73:
                  this.mxmlContent = [this._PostitHeaderComponentMultiline_LocaLabel1_i(),this._PostitHeaderComponentMultiline_BriskImageDynaLib1_i()];
               }
               §§goto(addr80);
            }
            this.gap = 3;
            if(_loc1_)
            {
            }
            §§goto(addr73);
         }
         this.percentWidth = 100;
         if(!_loc1_)
         {
            §§goto(addr73);
         }
         addr80:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this.textLabel);
            if(!(_loc2_ && Boolean(param1)))
            {
               §§pop().text = param1;
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
            §§goto(addr53);
         }
         if(param1.length > 17)
         {
            if(_loc3_)
            {
               §§push(this.textLabel);
               if(!_loc2_)
               {
                  addr53:
                  if(§§pop().styleName != "postitHeaderSmallMultiLine")
                  {
                     if(_loc3_)
                     {
                        addr60:
                        this.textLabel.styleName = "postitHeaderSmallMultiLine";
                     }
                  }
                  §§goto(addr62);
               }
            }
            §§goto(addr60);
         }
         addr62:
      }
      
      private function _PostitHeaderComponentMultiline_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "postitHeader";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.maxWidth = 195;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                     _loc1_.id = "textLabel";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     §§goto(addr89);
                  }
                  addr78:
                  this.textLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr89);
               }
            }
            BindingManager.executeBindings(this,"textLabel",this.textLabel);
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr78);
         }
         addr89:
         return _loc1_;
      }
      
      private function _PostitHeaderComponentMultiline_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "head_line";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.id = "line";
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
         }
         addr61:
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr78:
            this.line = _loc1_;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"line",this.line);
         addr94:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get line() : BriskImageDynaLib
      {
         return this._3321844line;
      }
      
      public function set line(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3321844line;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._3321844line = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"line",_loc2_,param1));
         addr62:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1055687225textLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

