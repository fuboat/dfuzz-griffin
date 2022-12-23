select  
  subq_1.c2 as c0
from 
  (select  
        ref_4.student_id2 as c0, 
        ref_4.student_id as c1, 
        ref_3.student_id3 as c2
      from 
        (select  
                ref_1.ttt as c0, 
                ref_0.student_id2 as c1, 
                ref_1.xxxxxxxx as c2, 
                ref_1.xxxxxxxx as c3
              from 
                students as ref_0
                  left join students3 as ref_1
                  on (EXISTS (
                      select  
                          92 as c0
                        from 
                          students3 as ref_2
                        where (1<>1)))
              where ref_1.xxxxxxxx <
-- 1529195746
 ref_0.student_id3) as subq_0
          left join students as ref_3
            inner join students as ref_4
            on ((select xxxxxxxx from students3)
                   ||
-- 1265122573
 ref_4.student_id)
          on (subq_0.c0 !=
-- 596516649
 subq_0.c2)
      where subq_0.c0 XOR
-- 1930772757
 subq_0.c3) as subq_1
where case when case when subq_1.c0 XOR
-- 470591100
 (select ttt from students3)
             then (select ttt from students3)
           else (select ttt from students3)
           end
         /
-- 653468858
 (select xxxxxxxx from students3)
         then (select xxxxxxxx from students3)
       else (select xxxxxxxx from students3)
       end
     MOD
-- 1665204916
 case when null &
-- 317097467
 (select xxxxxxxx from students3)
         then CONCAT_WS
-- 888482339
(
      nullif(null,
        VALUES
-- 1942739003
(
          subq_1.c0)),
      CHARSET
-- 1698487330
(
        DAYOFYEAR
-- 31797565
(
          subq_1.c0))) else CONCAT_WS
-- 888482339
(
      nullif(null,
        VALUES
-- 1942739003
(
          subq_1.c0)),
      CHARSET
-- 1698487330
(
        DAYOFYEAR
-- 31797565
(
          subq_1.c0))) end
    