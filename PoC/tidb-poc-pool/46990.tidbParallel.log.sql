select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  json_object
-- 437580891
(
    case when subq_0.c2 <
-- 2046765149
 subq_0.c2 then case when (subq_0.c2 <>
-- 1596162575
 subq_0.c2) 
          or (subq_0.c2 *
-- 671500150
 subq_0.c0) then nullif(coalesce(80,
            31),
          57) else nullif(coalesce(80,
            31),
          57) end
         else case when (subq_0.c2 <>
-- 1596162575
 subq_0.c2) 
          or (subq_0.c2 *
-- 671500150
 subq_0.c0) then nullif(coalesce(80,
            31),
          57) else nullif(coalesce(80,
            31),
          57) end
         end
      ,
    nullif(SECOND
-- 1383311154
(
        subq_0.c2),
      case when (1<>1) then 76 else 76 end
        )) as c7, 
  subq_0.c2 as c8, 
  subq_0.c0 as c9, 
  subq_0.c1 as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12, 
  subq_0.c1 as c13, 
  subq_0.c2 as c14, 
  subq_0.c2 as c15, 
  subq_0.c1 as c16, 
  91 as c17, 
  case when subq_0.c1 LIKE
-- 1068478961
 case when null AND
-- 2007949989
 subq_0.c2 then (select student_id from students)
           else (select student_id from students)
           end
         then case when subq_0.c2 LIKE
-- 1277044695
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
       else case when subq_0.c2 LIKE
-- 1277044695
 subq_0.c2 then subq_0.c2 else subq_0.c2 end
       end
     as c18, 
  subq_0.c0 as c19, 
  case when ((select xxxxxxxx from students3)
           LIKE
-- 1655293238
 subq_0.c0) 
      and (subq_0.c1 OR
-- 1101458630
 subq_0.c0) then subq_0.c1 else subq_0.c1 end
     as c20, 
  subq_0.c1 as c21, 
  AES_ENCRYPT
-- 1973234058
(
    subq_0.c1,
    (select ttt from students3)
      ) as c22, 
  subq_0.c0 as c23, 
  case when subq_0.c1 ^
-- 1287738131
 subq_0.c2 then 13 else 13 end
     as c24
from 
  (select  
        ref_2.ttt as c0, 
        ref_3.ttt as c1, 
        ref_2.xxxxxxxx as c2
      from 
        students as ref_0
            inner join students3 as ref_1
            on (72 &
-- 431845028
 null)
          inner join students3 as ref_2
            right join students3 as ref_3
            on ((ref_3.student_id4 AND
-- 1213115183
 ref_2.xxxxxxxx) 
                or ((ref_3.student_id4 *
-- 1268262903
 ref_3.xxxxxxxx) 
                  or ((ref_3.student_id4 |
-- 1692540090
 ref_3.xxxxxxxx) 
                    and (ref_3.xxxxxxxx is not NULL))))
          on (ref_3.ttt <>
-- 2088035756
 ref_3.xxxxxxxx)
      where (ref_3.ttt OR
-- 119548702
 ref_3.student_id4) 
        or (EXISTS (
          select  
              ref_5.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2, 
              ref_0.student_id as c3
            from 
              students as ref_4
                  left join students3 as ref_5
                  on ((1=1))
                left join students3 as ref_6
                on (ref_3.ttt <=
-- 353230689
 ref_5.xxxxxxxx)
            where ((ref_5.xxxxxxxx is NULL) 
                and ((ref_4.student_id3 !=
-- 1439614592
 ref_4.student_id3) 
                  or (null >
-- 1299474984
 (select ttt from students3)
                      ))) 
              and ((ref_4.student_id2 AND
-- 840279858
 ref_5.ttt) 
                and (60 *
-- 1268262903
 ref_3.xxxxxxxx))))) as subq_0
where subq_0.c0 MOD
-- 2016162246
 VALUES
-- 641006727
(
    subq_0.c1)