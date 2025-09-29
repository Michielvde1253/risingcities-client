package net.bigpoint.cityrama.model.field.fieldInfoLayer.vo
{
   import mx.collections.ArrayList;
   import net.bigpoint.cityrama.model.detailViews.vo.SimpleItemVo;
   import net.bigpoint.util.LocaUtils;
   
   public class FieldInfoLayerBoulderVo extends FieldInfoLayerHeaderVo
   {
      private var _demolitionCosts:Number;
      
      private var _vcStock:Number;
      
      public function FieldInfoLayerBoulderVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function set vcStock(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._vcStock = param1;
         }
      }
      
      public function set demolitionCosts(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._demolitionCosts = param1;
         }
      }
      
      public function get costData() : ArrayList
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ArrayList = new ArrayList();
         if(_loc2_)
         {
            if(this.affordable)
            {
               if(_loc3_)
               {
               }
               addr54:
            }
            else
            {
               _loc1_.addItem(new SimpleItemVo(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.removeCost"),this._demolitionCosts,this._demolitionCosts,"layer_cc_icon","gui_resources_icons","","",-1));
            }
            §§goto(addr72);
         }
         _loc1_.addItem(new SimpleItemVo(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.removeCost"),this._demolitionCosts,this._demolitionCosts,"layer_cc_icon","gui_resources_icons"));
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         addr72:
         return _loc1_;
      }
      
      public function get affordable() : Boolean
      {
         return this._demolitionCosts <= this._vcStock;
      }
   }
}

