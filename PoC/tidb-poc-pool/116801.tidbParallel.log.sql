select  
  subq_0.c0 as c0
from 
  (select  
          ref_3.student_id2 as c0
        from 
          students as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id !=
-- 1365180540
 ref_0.student_id)
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_2.student_id4 <
-- 159259470
 ref_3.student_id3)
              on (ref_3.student_id2 OR
-- 1665204916
 ref_2.student_id4)
            right join students3 as ref_4
              left join students as ref_5
                left join students3 as ref_6
                on ((1<>1))
              on (ref_4.ttt = ref_6.ttt )
            on ((ref_6.xxxxxxxx is not NULL) 
                and (ref_1.xxxxxxxx *
-- 438792350
 ref_4.xxxxxxxx))
        where JSON_MERGE_PRESERVE
-- 1243018184
(
            ref_2.xxxxxxxx,
            ref_5.student_id) is not NULL) as subq_0
    inner join students3 as ref_7
        left join students3 as ref_8
        on ((41 is not NULL) 
            or ((ref_7.xxxxxxxx !=
-- 1101513929
 ref_8.xxxxxxxx) 
              and (ref_7.ttt LIKE
-- 861543921
 ref_7.ttt)))
      inner join students3 as ref_9
          inner join students as ref_10
          on (ref_9.student_id4 = ref_10.student_id )
        right join students as ref_11
        on ((1<>1))
      on (VALUES
-- 571876647
(
            ref_9.student_id4) MOD
-- 136495343
 ref_7.ttt)
    on (ref_9.ttt |
-- 1388391521
 ref_7.ttt)
where 2 is not NULL