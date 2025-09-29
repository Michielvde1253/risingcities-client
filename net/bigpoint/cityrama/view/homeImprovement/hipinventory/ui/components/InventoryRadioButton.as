package net.bigpoint.cityrama.view.homeImprovement.hipinventory.ui.components
{
   import spark.components.RadioButton;
   
   public class InventoryRadioButton extends RadioButton
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "labelDisplay":false,
            "iconDisplay":false
         };
      }
      
      private var _amountLabelValue:String = "";
      
      public function InventoryRadioButton()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
         }
      }
      
      public function set amountLabelValue(param1:String) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            label = this._amountLabelValue = param1;
         }
      }
   }
}

