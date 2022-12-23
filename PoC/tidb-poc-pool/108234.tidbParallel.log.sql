select  
  ref_8.student_id2 as c0, 
  ascii
-- 320221155
(
    subq_1.c8) as c1, 
  ref_10.student_id3 as c2
from 
  (select  
          ref_2.student_id4 as c0
        from 
          students3 as ref_0
            right join students3 as ref_1
              left join students3 as ref_2
              on (ref_1.ttt &
-- 875717581
 ref_2.ttt)
            on (ref_0.ttt /
-- 785915741
 ref_2.student_id4)
        where ((ref_2.student_id4 LIKE
-- 1273707662
 ref_2.xxxxxxxx) 
            or (ref_0.student_id4 %
-- 466805858
 ref_0.ttt)) 
          or ((ref_1.ttt !=
-- 684714733
 ref_1.xxxxxxxx) 
            and ((1<>1)))) as subq_0
    inner join students3 as ref_3
        inner join (select  
              ref_5.student_id as c0, 
              ref_5.student_id3 as c1, 
              ref_7.student_id4 as c2, 
              (select ttt from students3)
                 as c3, 
              ref_7.xxxxxxxx as c4, 
              ref_5.student_id as c5, 
              ref_5.student_id2 as c6, 
              ref_4.ttt as c7, 
              ref_6.ttt as c8
            from 
              students3 as ref_4
                  right join students as ref_5
                  on (ref_4.student_id4 = ref_5.student_id )
                inner join students3 as ref_6
                  inner join students3 as ref_7
                  on (ref_7.student_id4 !=
-- 240094112
 ref_6.student_id4)
                on (ref_6.ttt !=
-- 650376838
 ref_7.ttt)
            where ref_6.xxxxxxxx &
-- 754975230
 ref_6.student_id4) as subq_1
        on (subq_1.c3 =
-- 336351825
 subq_1.c1)
      right join students as ref_8
            inner join students as ref_9
            on ((1=1))
          inner join students as ref_10
          on (((select xxxxxxxx from students3)
                   !=
-- 1894568290
 ref_8.student_id2) 
              and (ref_9.student_id2 MOD
-- 380046549
 (select ttt from students3)
                  ))
        inner join students as ref_11
        on (null &&
-- 1134550627
 ref_11.student_id3)
      on (ref_3.student_id4 = ref_11.student_id )
    on (subq_1.c1 |
-- 2038531336
 VALUES
-- 696852701
(
          subq_1.c8))
where subq_1.c3 LIKE
-- 1768580150
 ref_3.xxxxxxxx