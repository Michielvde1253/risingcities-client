package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   
   public class CinemaFieldObjectVo extends SpecialFieldObjectVo
   {
      private var _viewsToday:uint = 0;
      
      private var _maxViews:uint = 0;
      
      private var _disabled:Boolean;
      
      private var _inMaintenance:Boolean;
      
      public function CinemaFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super(param1);
         }
      }
      
      override public function get useConstructionAsset() : Boolean
      {
         return false;
      }
      
      override public function isUnderConstruction() : Boolean
      {
         return false;
      }
      
      public function get videoAvailable() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this.disabled);
            if(_loc2_ || _loc1_)
            {
               §§push(!§§pop());
               if(!(_loc1_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(!_loc1_)
                     {
                        §§pop();
                        if(_loc1_ && _loc2_)
                        {
                        }
                        addr79:
                        §§push(this._viewsToday < this._maxViews);
                        if(_loc1_ && _loc1_)
                        {
                           §§goto(addr93);
                        }
                     }
                  }
               }
               return §§pop();
            }
            addr71:
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr79);
               }
               §§goto(addr93);
            }
            addr93:
            return §§pop();
            §§push(false);
         }
         §§push(this.inMaintenance);
         if(!_loc1_)
         {
            §§push(!§§pop());
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr93);
         }
         §§goto(addr71);
      }
      
      public function set viewsToday(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._viewsToday = param1;
         }
      }
      
      public function set maxViews(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._maxViews = param1;
         }
      }
      
      public function get disabled() : Boolean
      {
         return this._disabled;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._disabled = param1;
         }
      }
      
      public function get inMaintenance() : Boolean
      {
         return this._inMaintenance;
      }
      
      public function set inMaintenance(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._inMaintenance = param1;
         }
      }
   }
}

