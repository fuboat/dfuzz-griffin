WITH 
jennifer_0 AS (select  
    (select student_id4 from students3)
       as c0, 
    ref_7.student_id4 as c1, 
    ref_0.xxxxxxxx as c2
  from 
    students3 as ref_0
        inner join students as ref_1
            inner join students3 as ref_2
              inner join students as ref_3
              on (ref_2.student_id4 >=
-- 70788355
 ref_3.student_id3)
            on (ref_1.student_id2 = ref_2.student_id4 )
          inner join students as ref_4
          on (ref_1.student_id3 = ref_4.student_id )
        on (ref_3.student_id2 <=
-- 1281830857
 14)
      inner join (select  
              ref_5.student_id as c0
            from 
              students as ref_5
            where 81 is NULL) as subq_0
        right join students3 as ref_6
              left join students3 as ref_7
              on ((1<>1))
            inner join students as ref_8
            on ((1<>1))
          inner join students as ref_9
          on (28 !=
-- 1708302647
 ref_9.student_id3)
        on (subq_0.c0 = ref_8.student_id )
      on (ref_3.student_id !=
-- 1708302647
 ref_4.student_id)
  where ref_3.student_id3 ==
-- 318561886
 ref_1.student_id3)
select  
    ref_10.xxxxxxxx as c0, 
    case when ref_10.xxxxxxxx LIKE
-- 1106059479
 ref_10.xxxxxxxx then cast(coalesce(ref_10.student_id4,
        ref_10.student_id4) as INT) else cast(coalesce(ref_10.student_id4,
        ref_10.student_id4) as INT) end
       as c1, 
    ref_10.xxxxxxxx as c2, 
    (select xxxxxxxx from students3)
       as c3, 
    ref_10.student_id4 as c4
  from 
    students3 as ref_10
  where cast(nullif(ref_10.student_id4,
      ref_10.student_id4) as INT) is NULL
