package net.bigpoint.cityrama.view.hud.ui.components
{
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class SimpleTextBar extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && SimpleTextBar))
      {
         _skinParts = {"labelDisplay":true};
      }
      
      private var _label:String = "";
      
      private var _labelIsDirty:Boolean;
      
      public var labelDisplay:LocaLabel;
      
      public function SimpleTextBar()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function get label() : String
      {
         return this._label;
      }
      
      public function set label(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this._label)
            {
               if(_loc3_ || _loc3_)
               {
                  this._label = param1;
                  if(_loc3_)
                  {
                     this._labelIsDirty = true;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            super.partAdded(param1,param2);
            if(!(_loc3_ && _loc3_))
            {
               if(param2 == this.labelDisplay)
               {
                  if(!_loc3_)
                  {
                     this._labelIsDirty = true;
                     if(_loc3_)
                     {
                     }
                  }
                  addr51:
                  invalidateProperties();
               }
            }
            §§goto(addr53);
         }
         this.labelDisplay.maxDisplayedLines = 1;
         if(_loc4_)
         {
            §§goto(addr51);
         }
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc1_))
            {
               if(this._labelIsDirty)
               {
                  if(!_loc2_)
                  {
                     this._labelIsDirty = false;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
               }
               §§goto(addr62);
            }
            §§goto(addr60);
         }
         this.labelDisplay.text = this._label;
         if(!_loc2_)
         {
            addr60:
            invalidateProperties();
            §§goto(addr62);
         }
         addr62:
      }
   }
}

