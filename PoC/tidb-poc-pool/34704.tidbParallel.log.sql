select  
  ref_4.student_id3 as c0, 
  nullif(subq_2.c6,
    subq_4.c10) as c1, 
  case when subq_1.c0 is NULL then subq_2.c1 else subq_2.c1 end
     as c2, 
  subq_4.c16 as c3
from 
  (select  
          subq_0.c9 as c0, 
          subq_0.c2 as c1
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id as c1, 
                ref_0.student_id3 as c2, 
                ref_0.student_id2 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id3 as c5, 
                ref_0.student_id3 as c6, 
                ref_0.student_id3 as c7, 
                ref_0.student_id as c8, 
                ref_0.student_id2 as c9
              from 
                students as ref_0
              where ref_0.student_id !=
-- 2144914669
 null) as subq_0
        where (null *
-- 1201909144
 subq_0.c1) 
          or (subq_0.c0 LIKE
-- 2088192005
 null)) as subq_1
    right join (select  
              (select student_id4 from students3)
                 as c0, 
              ref_1.student_id2 as c1, 
              ref_1.student_id3 as c2, 
              ref_1.student_id2 as c3, 
              ref_1.student_id2 as c4, 
              ref_1.student_id as c5, 
              (select student_id from students)
                 as c6, 
              ref_1.student_id3 as c7, 
              ref_1.student_id as c8, 
              ref_1.student_id3 as c9
            from 
              students as ref_1
            where (select xxxxxxxx from students3)
                 /
-- 851449751
 ref_1.student_id3) as subq_2
        inner join (select  
              ref_2.student_id as c0, 
              ref_2.student_id as c1
            from 
              students as ref_2
            where ref_2.student_id3 LIKE
-- 437340272
 (select xxxxxxxx from students3)
                ) as subq_3
        on ((1<>1))
      inner join students3 as ref_3
            left join students as ref_4
            on ((select ttt from students3)
                   &
-- 1670225106
 ref_3.xxxxxxxx)
          inner join (select  
                ref_5.student_id4 as c0, 
                14 as c1, 
                (select xxxxxxxx from students3)
                   as c2, 
                ref_6.student_id2 as c3, 
                ref_5.xxxxxxxx as c4, 
                (select student_id2 from students)
                   as c5, 
                ref_5.student_id4 as c6, 
                ref_5.student_id4 as c7, 
                ref_5.xxxxxxxx as c8, 
                ref_5.student_id4 as c9, 
                ref_6.student_id as c10, 
                ref_6.student_id as c11, 
                ref_6.student_id3 as c12, 
                ref_6.student_id2 as c13, 
                ref_5.student_id4 as c14, 
                ref_5.ttt as c15, 
                ref_5.student_id4 as c16, 
                ref_5.ttt as c17, 
                ref_6.student_id2 as c18, 
                ref_6.student_id as c19, 
                (select student_id2 from students)
                   as c20, 
                ref_5.student_id4 as c21, 
                ref_5.student_id4 as c22, 
                ref_5.student_id4 as c23
              from 
                students3 as ref_5
                  left join students as ref_6
                  on (null &
-- 484402159
 ref_5.xxxxxxxx)
              where (select xxxxxxxx from students3)
                   %
-- 708041782
 ref_6.student_id) as subq_4
          on (((1<>1)) 
              and (((1=1)) 
                or ((1<>1))))
        right join (select  
              ref_7.ttt as c0, 
              ref_7.xxxxxxxx as c1, 
              ref_7.xxxxxxxx as c2, 
              ref_7.ttt as c3, 
              ref_7.ttt as c4, 
              ref_7.ttt as c5, 
              ref_7.student_id4 as c6, 
              ref_7.ttt as c7, 
              ref_7.ttt as c8
            from 
              students3 as ref_7
            where ref_7.ttt OR
-- 1123913731
 ref_7.xxxxxxxx) as subq_5
        on ((98 MOD
-- 837035197
 subq_5.c8) 
            or (subq_4.c16 is not NULL))
      on ((select student_id from students)
             is NULL)
    on (subq_5.c2 ^
-- 750586886
 subq_4.c5)
where case when (select student_id from students)
         &
-- 1336379455
 CHARACTER_LENGTH
-- 584913175
(
        subq_4.c10) then subq_5.c4 else subq_5.c4 end
     /
-- 482680617
 case when subq_5.c3 MOD
-- 1214520584
 subq_4.c0 then VALUES
-- 949809725
(
      subq_4.c17) else VALUES
-- 949809725
(
      subq_4.c17) end
    