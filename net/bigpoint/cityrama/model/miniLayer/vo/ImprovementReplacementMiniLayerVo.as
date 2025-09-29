package net.bigpoint.cityrama.model.miniLayer.vo
{
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   
   public class ImprovementReplacementMiniLayerVo extends ImprovementMiniLayerVo
   {
      public static const STATE_REPLACE:String = "STATE_REPLACE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && ImprovementReplacementMiniLayerVo))
      {
         STATE_REPLACE = "STATE_REPLACE";
         if(_loc1_ || _loc1_)
         {
         }
         §§goto(addr40);
      }
      
      public static const STATE_REPLACE_EXPIRED:String = "STATE_REPLACE_EXPIRED";
      
      addr40:
      
      private var _newImprovement:ImprovementVo;
      
      private var _state:String;
      
      public function ImprovementReplacementMiniLayerVo(param1:ImprovementMiniLayerVo)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr50);
         }
         improvementVo = param1.improvementVo;
         if(!_loc3_)
         {
            slotId = param1.slotId;
            if(!_loc3_)
            {
               §§goto(addr50);
            }
            addr50:
            buildingId = param1.buildingId;
            if(!_loc3_)
            {
               addr56:
               currentTime = param1.currentTime;
               if(_loc3_)
               {
               }
               §§goto(addr66);
            }
            realCurrency = param1.realCurrency;
            addr66:
            return;
         }
         §§goto(addr56);
      }
      
      public function get newImprovement() : ImprovementVo
      {
         return this._newImprovement;
      }
      
      public function set newImprovement(param1:ImprovementVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._newImprovement = param1;
         }
      }
      
      public function get state() : String
      {
         return this._state;
      }
      
      public function set state(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._state = param1;
         }
      }
      
      public function get oldImproData() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(improvementVo)
            {
               if(!_loc2_)
               {
                  return ImprovementLayerProxy.improvementGfx(improvementVo.config);
               }
            }
         }
         return null;
      }
      
      public function get newImproData() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._newImprovement)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  return ImprovementLayerProxy.improvementGfx(this._newImprovement.config);
               }
            }
         }
         return null;
      }
      
      public function get oldImproBackground() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(improvementVo)
            {
               if(!(_loc1_ && _loc2_))
               {
                  return ImprovementLayerProxy.improvementBackground(improvementVo.config.quality);
               }
            }
         }
         return null;
      }
      
      public function get newImproBackground() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            if(this._newImprovement)
            {
               if(_loc2_ || _loc2_)
               {
               }
            }
            return null;
         }
         return ImprovementLayerProxy.improvementBackground(this._newImprovement.config.quality);
      }
      
      public function get newImproBadge() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._newImprovement)
            {
               if(!(_loc1_ && _loc2_))
               {
                  return ImprovementLayerProxy.improvementQualityBadge(this._newImprovement.config.quality);
               }
            }
         }
         return null;
      }
      
      public function get oldImproBadge() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            if(improvementVo)
            {
               if(_loc2_)
               {
               }
            }
            return null;
         }
         return ImprovementLayerProxy.improvementQualityBadge(improvementVo.config.quality);
      }
      
      public function get oldImproName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(improvementVo)
            {
               if(_loc2_)
               {
               }
            }
            return "";
         }
         return ImprovementLayerProxy.improvementName(improvementVo.config);
      }
      
      public function get newImproName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._newImprovement)
            {
               if(_loc1_ || _loc2_)
               {
                  return ImprovementLayerProxy.improvementName(this._newImprovement.config);
               }
            }
         }
         return "";
      }
   }
}

